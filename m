From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gir-rs: 0.19.0 -> 0.21.0
Date: Tue, 19 Aug 2025 10:34:27 +0000
Message-ID: <434955.patch.fe6d429d05da@nixpkgs.nixlore.dev>
In-Reply-To: <434955@nixpkgs.nixlore.dev>
References: <434955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434955/commits/fe6d429d05dac33632f48044f6c8cc4eceff7f4c
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gtk-rs/gir/compare/0.19.0...0.21.0
---
 pkgs/by-name/gi/gir-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gir-rs/package.nix b/pkgs/by-name/gi/gir-rs/package.nix
index cb3a90c84cdf..d2f49f131d73 100644
--- a/pkgs/by-name/gi/gir-rs/package.nix
+++ b/pkgs/by-name/gi/gir-rs/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.19.0";
+  version = "0.21.0";
 in
 rustPlatform.buildRustPackage {
   pname = "gir";
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage {
     owner = "gtk-rs";
     repo = "gir";
     rev = version;
-    sha256 = "sha256-GAAK4ej16e5/sjnPOVWs4ul1H9sqa+tDE8ky9tbB9No=";
+    sha256 = "sha256-fjfTB621DwnCRXTsoGxISk+4XblMbjX5dzY+M8uDZ80=";
   };
 
-  cargoHash = "sha256-ObEXOaEdwJpaLJDkcSmAK86P7E6y0eUQQHFpX4hsuog=";
+  cargoHash = "sha256-wT09qXGx4+oJ9MhZqpG9jZ1yMYT/JJ2bJ6z1CT7wqUQ=";
 
   postPatch = ''
     rm build.rs
