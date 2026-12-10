From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsop: 0.12.0 -> 0.13.0
Date: Thu, 10 Dec 2026 21:36:05 +0000
Message-ID: <600508.patch.741549bd09ca@nixpkgs.nixlore.dev>
In-Reply-To: <600508@nixpkgs.nixlore.dev>
References: <600508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600508/commits/741549bd09caea0804bc4a7f057447429b00289b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
index 98afcc4a805f..091317b4dc76 100644
--- a/pkgs/by-name/rs/rsop/package.nix
+++ b/pkgs/by-name/rs/rsop/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsop";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromCodeberg {
     owner = "heiko";
     repo = "rsop";
     rev = "rsop/v${finalAttrs.version}";
-    hash = "sha256-0sXrXDROuqUT6psFdHyxWAaijQqBIyaguR7m3SwY5to=";
+    hash = "sha256-0+xmdJcEIRbJClvDbRuBff4A82X6c2MvgZevud1+RFs=";
   };
 
-  cargoHash = "sha256-Oee/9ja5QuBxDr56dO5998RVpdZD/rwSoQGVilGbH5Q=";
+  cargoHash = "sha256-JRK4e0uiIVnev4cWsnZ7MpGceFwGQpq2aWrqh8rLfm0=";
 
   nativeBuildInputs = [ pkg-config ];
 
