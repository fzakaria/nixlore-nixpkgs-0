From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] scryer-prolog: move CARGO_* env vars into env for structuredAttrs
Date: Tue, 17 Feb 2026 12:47:07 +0000
Message-ID: <491382.patch.ce1cdecdce9e@nixpkgs.nixlore.dev>
In-Reply-To: <491382@nixpkgs.nixlore.dev>
References: <491382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491382/commits/ce1cdecdce9e6d61fc1f4a3eed1ca7dac86a357f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scryer-prolog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scryer-prolog/package.nix b/pkgs/by-name/sc/scryer-prolog/package.nix
index 1fba7059afdd..2c3fe35fa29e 100644
--- a/pkgs/by-name/sc/scryer-prolog/package.nix
+++ b/pkgs/by-name/sc/scryer-prolog/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  CARGO_FEATURE_USE_SYSTEM_LIBS = true;
+  env.CARGO_FEATURE_USE_SYSTEM_LIBS = true;
 
   meta = {
     description = "Modern Prolog implementation written mostly in Rust";
