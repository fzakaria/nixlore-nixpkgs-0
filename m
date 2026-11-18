From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.3.5 -> 2.3.6
Date: Wed, 18 Nov 2026 10:06:11 +0000
Message-ID: <589866.patch.6179d8ba3545@nixpkgs.nixlore.dev>
In-Reply-To: <589866@nixpkgs.nixlore.dev>
References: <589866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589866/commits/6179d8ba35455ae042c41a7232b6df239a8f6d26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 3a137325ae46..608f3fbacc52 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.3.5";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-dNP2jqiY9JD2+foto61gTim8bmjqa5ab0GPxbBOgMys=";
+    hash = "sha256-9ewU9PfMPxcZo34hvtzOIfrNoWuQ/InDylvH/r6B3xk=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "phpstan";
       repo = "turbo-ext";
       tag = finalAttrs.version;
-      hash = "sha256-5pF3XK4NyjOltAQvHFK4rhghpaxoNwbAmwrd26FA8jY=";
+      hash = "sha256-uTLP2GcVSw7yJh1hwkf9qJ0DB/D3p1xDY9F+6HUJmbY=";
     };
 
     turbo = php.buildPecl {
