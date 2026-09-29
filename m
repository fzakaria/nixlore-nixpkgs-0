From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsedmarc: 11.0.2 -> 11.0.4
Date: Tue, 29 Sep 2026 14:42:56 +0000
Message-ID: <568292.patch.e4e8142b0c33@nixpkgs.nixlore.dev>
In-Reply-To: <568292@nixpkgs.nixlore.dev>
References: <568292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568292/commits/e4e8142b0c33481a3f2dc53c069a0287449659af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index e4b743564bcc..82eb9346ad99 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
-  version = "11.0.2";
+  version = "11.0.4";
   pyproject = true;
 
   outputs = [
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = finalAttrs.version;
-    hash = "sha256-e7AU09oMV5G56mQXKSYlMVrZ7is5zsa2hmj/770sWig=";
+    hash = "sha256-jRPOg1bQgNCpb7uLUjYkxvh2ELnS1VGlFQRzuRgJ4Sw=";
   };
 
   postPatch = ''
