From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wlgreet: correct license
Date: Thu, 26 Mar 2026 20:36:17 +0000
Message-ID: <503844.patch.329f778bf64d@nixpkgs.nixlore.dev>
In-Reply-To: <503844@nixpkgs.nixlore.dev>
References: <503844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503844/commits/329f778bf64ddaaab17964c268bde5215812c1f3
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlgreet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlgreet/package.nix b/pkgs/by-name/wl/wlgreet/package.nix
index d2cec5bca71b..71cca52b2877 100644
--- a/pkgs/by-name/wl/wlgreet/package.nix
+++ b/pkgs/by-name/wl/wlgreet/package.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Raw wayland greeter for greetd, to be run under sway or similar";
     mainProgram = "wlgreet";
     homepage = "https://git.sr.ht/~kennylevinsen/wlgreet";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
