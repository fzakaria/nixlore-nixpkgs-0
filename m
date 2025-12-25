From: "Yusuf Raji" <raji.yusuf234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcast-client: enable Darwin platform
Date: Thu, 25 Dec 2025 20:06:11 +0000
Message-ID: <474186.patch.d5cd5ccf3874@nixpkgs.nixlore.dev>
In-Reply-To: <474186@nixpkgs.nixlore.dev>
References: <474186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474186/commits/d5cd5ccf387441a8cee376d4613a5588dafa4d60
X-GitHub-Login: yusufraji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcast-client/package.nix b/pkgs/by-name/fc/fcast-client/package.nix
index c43a06f76ef6..7a101b9bc6a2 100644
--- a/pkgs/by-name/fc/fcast-client/package.nix
+++ b/pkgs/by-name/fc/fcast-client/package.nix
@@ -33,6 +33,6 @@ rustPlatform.buildRustPackage rec {
     '';
     mainProgram = "fcast";
     maintainers = with lib.maintainers; [ yusufraji ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
