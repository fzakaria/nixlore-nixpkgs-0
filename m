From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsedmarc: 11.0.2 -> 11.0.3
Date: Wed, 14 Oct 2026 16:46:44 +0000
Message-ID: <574060.patch.02c30c67827f@nixpkgs.nixlore.dev>
In-Reply-To: <574060@nixpkgs.nixlore.dev>
References: <574060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574060/commits/02c30c67827f8a82b94e88eb9261cace2f7142c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index e4b743564bcc..236606a2f85d 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
-  version = "11.0.2";
+  version = "11.0.3";
   pyproject = true;
 
   outputs = [
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = finalAttrs.version;
-    hash = "sha256-e7AU09oMV5G56mQXKSYlMVrZ7is5zsa2hmj/770sWig=";
+    hash = "sha256-fW482BFET4/cSIdeBgRKcaHgQk4HJSOpoKMtnZ9SRtM=";
   };
 
   postPatch = ''
