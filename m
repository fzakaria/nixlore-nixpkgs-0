From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/43] tgrep: 1.2.7 -> 1.2.9
Date: Thu, 26 Nov 2026 08:15:01 +0000
Message-ID: <593487.patch.99fba3d270b8@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/99fba3d270b83cc50d1519147dec6ff4bb4be1b0
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 66905edbfed8..b1279d9d449c 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.2.7";
+  version = "1.2.9";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ux5oA86H+MR3uJszdVpkn4hJ0eBZgdwenNhVFvpngYg=";
+    hash = "sha256-beAyi8/3kozordVSynT0DI+hWQgtod4BbLaNQszYm5Y=";
   };
 
-  cargoHash = "sha256-a4evdc/1RRoe1BPPLDKTekSUwfYcNjrlQU7Jf67/Wys=";
+  cargoHash = "sha256-ffkii2n7+s3B8HOdJFOeZd2WhEzaT+50zUeq+yA9dBI=";
 
   nativeBuildInputs = [ pkg-config ];
 
