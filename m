From: "MATE-linux" <mdontsov2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] extera-next: restrict to Linux platform
Date: Sun, 19 Jul 2026 15:43:52 +0000
Message-ID: <543532.patch.8a810d7ca9e0@nixpkgs.nixlore.dev>
In-Reply-To: <543532@nixpkgs.nixlore.dev>
References: <543532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543532/commits/8a810d7ca9e0bab1cca5cdf0a6f1f22825dc1dea
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extera-next/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index 31ea61d0ebe4..d2d7beaf1e5f 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -70,6 +70,7 @@ flutter341.buildFlutterApplication (
         MATE-linux
       ];
       badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.linux;
     }
     // lib.optionalAttrs (targetFlutterPlatform == "linux") {
       mainProgram = "extera-next";
