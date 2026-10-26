From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsedmarc: 11.0.4 -> 11.0.5
Date: Mon, 26 Oct 2026 16:26:50 +0000
Message-ID: <579294.patch.5035710136b5@nixpkgs.nixlore.dev>
In-Reply-To: <579294@nixpkgs.nixlore.dev>
References: <579294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579294/commits/5035710136b58beec8551b3a90989dcd06c1259f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 82eb9346ad99..57e421ab30b0 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
-  version = "11.0.4";
+  version = "11.0.5";
   pyproject = true;
 
   outputs = [
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = finalAttrs.version;
-    hash = "sha256-jRPOg1bQgNCpb7uLUjYkxvh2ELnS1VGlFQRzuRgJ4Sw=";
+    hash = "sha256-R5zflb4XUExirHFvH9vr9jpRMlb2HWcbS+lujyBX3hE=";
   };
 
   postPatch = ''
