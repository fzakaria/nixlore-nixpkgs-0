From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: 0.22.0 -> 0.22.1
Date: Thu, 13 Aug 2026 17:56:39 +0000
Message-ID: <552367.patch.41351f9e9a7f@nixpkgs.nixlore.dev>
In-Reply-To: <552367@nixpkgs.nixlore.dev>
References: <552367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552367/commits/41351f9e9a7f45f095ff676a62ff8b44bc4d138b
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supersonic/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 2f9caf6fe321..f357dbb16923 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -23,20 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "supersonic";
-  version = "0.22.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
-    owner = "dweymouth";
+    owner = "supersonic-app";
     repo = "supersonic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ynw/NLDk2AVmn30llFtt/A9hEheUZ+/VZqXOIdiUSxQ=";
+    hash = "sha256-cK5iFVvu7aGtxQXdFN13EWHoxfC1CPIUqLglfdMq+Ww=";
   };
 
-  vendorHash = "sha256-W5Uwma72lqJB+QHkSasi7WArsYlfXLVPph9TlDSxFEk=";
-
-  # "go mod vendor" fails to build; go-gl/glfw fails with an error like:
-  # xdg-shell-client-protocol.h: No such file or directory
-  proxyVendor = true;
+  vendorHash = "sha256-2mbWUaHB+jJkuwYrZ0xqrl5Ndj4Kuh07t1LSz66SWO8=";
 
   nativeBuildInputs = [
     copyDesktopItems
