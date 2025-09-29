From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucola: 0.5.0 -> 0.6.0
Date: Mon, 29 Sep 2025 15:24:30 +0000
Message-ID: <447206.patch.e1c22a646d85@nixpkgs.nixlore.dev>
In-Reply-To: <447206@nixpkgs.nixlore.dev>
References: <447206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447206/commits/e1c22a646d8551a42204092d8148b8a750f6b80d
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pui Yong Qing <puiyongqing@gmail.com>
---
 pkgs/by-name/ru/rucola/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rucola/package.nix b/pkgs/by-name/ru/rucola/package.nix
index 954d2660dc67..b864ae5ce407 100644
--- a/pkgs/by-name/ru/rucola/package.nix
+++ b/pkgs/by-name/ru/rucola/package.nix
@@ -4,21 +4,22 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  openssl,
   stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "rucola";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "Linus-Mussmaecher";
     repo = "rucola";
     rev = "v${version}";
-    hash = "sha256-vBY6tkzLgZuSU5AqH3uzDwjPl/ayWY0S8uRvlgE/Wmw=";
+    hash = "sha256-BbR6m5meOyz1YpmBzhdyVvfhO15Qb/pDAXrMZUELK6Y=";
   };
 
-  cargoHash = "sha256-a1f+WSXMNaZCKc7bScknW9WW+Qi1CZIuNLdJseem11I=";
+  cargoHash = "sha256-asHlSvjYCnLCfd4xBZrjO9E499jcPktCV4cDgOf0kr8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     oniguruma
+    openssl
   ];
 
   env = {
