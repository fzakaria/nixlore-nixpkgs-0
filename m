From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vellum: 0.6.0 -> 0.7.0
Date: Sat, 03 Oct 2026 11:47:28 +0000
Message-ID: <569769.patch.6b5879df4511@nixpkgs.nixlore.dev>
In-Reply-To: <569769@nixpkgs.nixlore.dev>
References: <569769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569769/commits/6b5879df451175790a545f11cab836e59ca65238
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vellum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
index de66b9f9b8bf..32f1fb4a4fb0 100644
--- a/pkgs/by-name/ve/vellum/package.nix
+++ b/pkgs/by-name/ve/vellum/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vellum";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "greyxp1";
     repo = "vellum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uWGaCeENwaqg2+wbtfgpDAjxIsJbgUcMnvSPauwjcBI=";
+    hash = "sha256-tIPQ0uFnklgb39i0bS0Rz1jXJlVF6dz5jxMMxSyH+aA=";
   };
 
-  cargoHash = "sha256-quZW6jkGzvRHNgkJQS4entJyXeYftBOV89hKaFfQCDw=";
+  cargoHash = "sha256-uycCEO07mrucAxbgsePcUjy0qyRSDJQqGftHZ6ujWMg=";
 
   __structuredAttrs = true;
 
