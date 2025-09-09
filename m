From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dash: add missing test dependency psutils
Date: Tue, 09 Sep 2025 18:07:44 +0000
Message-ID: <441543.patch.56ed1d99da37@nixpkgs.nixlore.dev>
In-Reply-To: <441543@nixpkgs.nixlore.dev>
References: <441543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441543/commits/56ed1d99da37a734dfb55c1086991ee3cb89ec26
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index 953eb9064a74..758059f872cd 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -111,6 +111,7 @@ buildPythonPackage rec {
     pytest-mock
     mock
     pyyaml
+    psutil
   ];
 
   disabledTestPaths = [
