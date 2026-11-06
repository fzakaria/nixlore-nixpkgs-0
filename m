From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dux-files: 2.1.0 -> 2.1.1
Date: Fri, 06 Nov 2026 17:22:03 +0000
Message-ID: <584096.patch.4581d6be59b6@nixpkgs.nixlore.dev>
In-Reply-To: <584096@nixpkgs.nixlore.dev>
References: <584096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584096/commits/4581d6be59b618d67b35843ace8b9cd6340d666d
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-files/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index adb08831b674..f1354cf719fc 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -15,7 +15,7 @@
 # Upstream requires Go 1.27, while the default buildGoModule still uses Go 1.26.
 buildGoLatestModule (finalAttrs: {
   pname = "dux-files";
-  version = "2.1.0";
+  version = "2.1.1";
 
   __structuredAttrs = true;
 
@@ -24,11 +24,11 @@ buildGoLatestModule (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-6ZXNmYqOJ3i3WvBZkbb7qvCgQ94w3PqKyszl9ZWjr7g=";
+    hash = "sha256-/0i4flJJ6xBxuEOTCeQy3PZlG2CLYBnqHUMZynFGI6M=";
   };
 
   modRoot = "core";
-  vendorHash = "sha256-uB4NesNB5JYghElmF8fOns3qa0icZeLBCYhde5AnysE=";
+  vendorHash = "sha256-IEWUzEoOaCpWKIRDJd2JaWQl0J+doeIvrunnbofYZqA=";
 
   subPackages = [ "cmd/dfiles" ];
   tags = [ "withshell" ];
