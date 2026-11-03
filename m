From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-weather: remove unused cargoExtraArgs
Date: Tue, 03 Nov 2026 08:10:12 +0000
Message-ID: <582582.patch.d8905b4872d0@nixpkgs.nixlore.dev>
In-Reply-To: <582582@nixpkgs.nixlore.dev>
References: <582582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582582/commits/d8905b4872d09f8795f315a361953e9173a7a912
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-weather/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
index 419571635816..2510d5cc3673 100644
--- a/pkgs/by-name/ni/nix-weather/package.nix
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -24,7 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-IkwCa+MioL2F3fiUYm3HQOeO2yb+58YQzM9YJ2oILj4=";
-  cargoExtraArgs = "-p nix-weather";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
