From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stax: 0.102.2 -> 0.118.0
Date: Fri, 14 Aug 2026 07:36:58 +0000
Message-ID: <552571.patch.8e6f595d30da@nixpkgs.nixlore.dev>
In-Reply-To: <552571@nixpkgs.nixlore.dev>
References: <552571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552571/commits/8e6f595d30daeeb77b50279e3b5ae79182ab4684
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stax/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
index 8bd9614d8569..05b8fb2e31b5 100644
--- a/pkgs/by-name/st/stax/package.nix
+++ b/pkgs/by-name/st/stax/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stax";
-  version = "0.102.2";
+  version = "0.118.0";
 
   src = fetchFromGitHub {
     owner = "cesarferreira";
     repo = "stax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ItRt0J2nR94nmg9L6Pion/OB7wW7mmMFE5CHZmr2Yvs=";
+    hash = "sha256-UfLosYrUsTM7RchRzEYo+uE7B+EeA/uxwHtXYqzpTfk=";
   };
 
   env.LIBGIT2_NO_VENDOR = 1;
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
-  cargoHash = "sha256-/jDIsdlCFXkvyuurZUes/+7/dX1BoHcWCDAkJwIwawI=";
+  cargoHash = "sha256-fninpDZQkD8vw5lQim9UT7J+HK3ucMdpcmcy0F/Qcog=";
 
   doInstallCheck = true;
   doCheck = false;
