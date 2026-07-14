From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textx: 4.3.0 -> 4.4.0
Date: Tue, 14 Jul 2026 06:58:06 +0000
Message-ID: <541718.patch.0fefeaa83683@nixpkgs.nixlore.dev>
In-Reply-To: <541718@nixpkgs.nixlore.dev>
References: <541718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541718/commits/0fefeaa83683e328596b68501808c87c9a312531
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index 30d2ba3a19d9..0a64ffc22f2a 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -12,14 +12,14 @@
 let
   textx = buildPythonPackage rec {
     pname = "textx";
-    version = "4.3.0";
+    version = "4.4.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "textx";
       repo = "textx";
       tag = version;
-      hash = "sha256-2sRMMbWJN9H34zD++9T499Y4+wv5ZSSkN6xevH2fuVs=";
+      hash = "sha256-bwwINUJiMG6Isi0/p1DsIzzlSa0y7xR4Q6OnpKy894s=";
     };
 
     outputs = [
