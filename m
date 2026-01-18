From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-remote-codecommit: use awscli2
Date: Sun, 18 Jan 2026 22:48:02 +0000
Message-ID: <481457.patch.ea9702fafcf3@nixpkgs.nixlore.dev>
In-Reply-To: <481457@nixpkgs.nixlore.dev>
References: <481457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481457/commits/ea9702fafcf34e13ccf7e0c0de54e379721d6f2b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-remote-codecommit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-remote-codecommit/package.nix b/pkgs/by-name/gi/git-remote-codecommit/package.nix
index c80e2458ece9..5174c9d7e862 100644
--- a/pkgs/by-name/gi/git-remote-codecommit/package.nix
+++ b/pkgs/by-name/gi/git-remote-codecommit/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  awscli,
+  awscli2,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [ botocore ];
 
   nativeCheckInputs = [
-    awscli
+    awscli2
   ]
   ++ (with python3Packages; [
     pytestCheckHook
