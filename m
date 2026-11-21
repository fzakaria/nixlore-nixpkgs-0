From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrode-scanner: 0.5.4 -> 0.6.0
Date: Sat, 21 Nov 2026 21:11:45 +0000
Message-ID: <591478.patch.0a99d96dec61@nixpkgs.nixlore.dev>
In-Reply-To: <591478@nixpkgs.nixlore.dev>
References: <591478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591478/commits/0a99d96dec61d5a9eecb3d2fa14c54738f13ffaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrode-scanner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corrode-scanner/package.nix b/pkgs/by-name/co/corrode-scanner/package.nix
index 478f3d1b01db..c628e62b582f 100644
--- a/pkgs/by-name/co/corrode-scanner/package.nix
+++ b/pkgs/by-name/co/corrode-scanner/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "corrode-scanner";
-  version = "0.5.4";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ul0gic";
     repo = "corrode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OMMDD/J1V33DpaNGJooiiCmbU+W11JweGs7fsb0XgR4=";
+    hash = "sha256-f0EQ2m8yJEAUN7GFsdalVSwTDUfrOvLtX5HebHz7+Pg=";
   };
 
-  cargoHash = "sha256-Pqs/hB2N59W8aiy/btWL1KQ68JPrczLXYX1deI4mdR0=";
+  cargoHash = "sha256-1NGrkhYaq4OD8gW0KltCLQjOkgACqkwXCnV68LZzwxM=";
 
   nativeBuildInputs = [ pkg-config ];
 
