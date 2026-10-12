From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thokr: 0.5.0 -> 0.7.0
Date: Mon, 12 Oct 2026 19:02:56 +0000
Message-ID: <573315.patch.f9c9641a3e26@nixpkgs.nixlore.dev>
In-Reply-To: <573315@nixpkgs.nixlore.dev>
References: <573315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573315/commits/f9c9641a3e26b5d1716d65444a7a64422004a200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thokr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thokr/package.nix b/pkgs/by-name/th/thokr/package.nix
index 78b0bf8479a7..381835ee2f0b 100644
--- a/pkgs/by-name/th/thokr/package.nix
+++ b/pkgs/by-name/th/thokr/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "thokr";
-  version = "0.5.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jrnxf";
     repo = "thokr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Ms90Eo2Bk9+QTOZv9fc73gQ1xwDntTbiwXsifF79ELE=";
+    sha256 = "sha256-ouirz8ogB15iDY3O1KpRo8HA1p/OQsT9UvZjfq2Soc0=";
   };
 
-  cargoHash = "sha256-U0nClfSQnliQEVX/PrG4B+TLqHNbL0xvttLukEGFKeI=";
+  cargoHash = "sha256-23e/YGz/If3zWnp925Ys3dnGYHJBQfdWKTbzCjVJa4E=";
 
   meta = {
     description = "Typing tui with visualized results and historical logging";
