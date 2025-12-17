From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomuks-web: 0.2512.0 -> 0.2601.0
Date: Wed, 17 Dec 2025 14:16:23 +0000
Message-ID: <471679.patch.c325fbaaa934@nixpkgs.nixlore.dev>
In-Reply-To: <471679@nixpkgs.nixlore.dev>
References: <471679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471679/commits/c325fbaaa934186951443634b51fffc264118c62
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 4bd5e5619e00..5d047a747f7d 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -11,15 +11,15 @@
 buildGoModule (
   finalAttrs:
   let
-    rev = "9de4eb7fe537b6a8c40977ea99b7e9a5816d62f4";
-    srcHash = "sha256-CC4CNizoi91dfyoNsaIqxAuBB62j8JB076QEIpncky0=";
+    rev = "82abf26775d59c642fa7ea5274cf8631cd6942c6";
+    srcHash = "sha256-CC4CNizoi91dfyoNsaIqxAuBB62j8JB076QEIpncky1=";
     vendorHash = "sha256-opx/NlWgLk1rUHbLJ6Vp2dMLheBdOtL+NgCmWE89H9g=";
     npmDepsHash = "sha256-mYeT07XfdAFYjwD4EfLRAgCZY0S8zj68p8UNGBpcpmQ=";
 
   in
   {
     pname = "gomuks-web";
-    version = "0.2512.0";
+    version = "0.2601.0";
 
     inherit vendorHash;
 
