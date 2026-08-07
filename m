From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wails3: 3.0.0-alpha2.117 -> 3.0.0-beta.3
Date: Fri, 07 Aug 2026 12:44:12 +0000
Message-ID: <550167.patch.00ae4495298b@nixpkgs.nixlore.dev>
In-Reply-To: <550167@nixpkgs.nixlore.dev>
References: <550167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550167/commits/00ae4495298be80fc1f1f94bdc7454f6e3443aa7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails3/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
index 117a9605a245..d7f277e83f42 100644
--- a/pkgs/by-name/wa/wails3/package.nix
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "wails3";
-  version = "3.0.0-alpha2.117";
+  version = "3.0.0-beta.3";
 
   __structuredAttrs = true;
 
@@ -17,13 +17,14 @@ buildGoModule (finalAttrs: {
     owner = "wailsapp";
     repo = "wails";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGMY+xlhclf+1YWJHiZI8/VVOz8e5bCOAw4XUDzecNI=";
+    hash = "sha256-bQIiE2Ah0MnIJUVSHZy8nUK3E6WGjI/qrxMwM+zy+Ww=";
   };
 
-  proxyVendor = true;
-  vendorHash = "sha256-HXUC9f8B+NA74I6wPf+VdqVpcyE+QoRaVWbYLQqOi1o=";
+  sourceRoot = "source/v3";
 
-  subPackages = [ "v3/cmd/wails3" ];
+  vendorHash = "sha256-evBFmY8hyd0PqUbcoigZ/6h/j3k8pGJSqry45z6L/1k=";
+
+  subPackages = [ "cmd/wails3" ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ webkitgtk_6_0 ];
