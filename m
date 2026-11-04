From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dux-files: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:24:53 +0000
Message-ID: <583093.patch.a93bef41f456@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093/commits/a93bef41f4561291792be3879ed39b7b04f4008e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-files/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index 8ed57c92f9cd..adb08831b674 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -15,7 +15,7 @@
 # Upstream requires Go 1.27, while the default buildGoModule still uses Go 1.26.
 buildGoLatestModule (finalAttrs: {
   pname = "dux-files";
-  version = "2.0.0";
+  version = "2.1.0";
 
   __structuredAttrs = true;
 
@@ -24,11 +24,11 @@ buildGoLatestModule (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-RH7H1mdX8Iswh69kcXOlfKw05MvBvqNC0UHaTr9VVso=";
+    hash = "sha256-6ZXNmYqOJ3i3WvBZkbb7qvCgQ94w3PqKyszl9ZWjr7g=";
   };
 
   modRoot = "core";
-  vendorHash = "sha256-FiRXQZtakQYiPn0ZqK+k+rG5ZcoaDm16T5t6Ankq/h8=";
+  vendorHash = "sha256-uB4NesNB5JYghElmF8fOns3qa0icZeLBCYhde5AnysE=";
 
   subPackages = [ "cmd/dfiles" ];
   tags = [ "withshell" ];
