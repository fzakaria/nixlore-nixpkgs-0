From: "Zhaith Izaliel" <zhaith.izaliel@ethereal-edelweiss.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-niri: 2.0.0 -> 2.1.0
Date: Thu, 04 Jun 2026 21:05:27 +0000
Message-ID: <528134.patch.bb9df9ffed9c@nixpkgs.nixlore.dev>
In-Reply-To: <528134@nixpkgs.nixlore.dev>
References: <528134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528134/commits/bb9df9ffed9ce903e36155013e2dc9cff56bba2c
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-niri/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
index de670bd7c06f..d3d81b23e81a 100644
--- a/pkgs/by-name/ii/iio-niri/package.nix
+++ b/pkgs/by-name/ii/iio-niri/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iio-niri";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "Zhaith-Izaliel";
     repo = "iio-niri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-foE+bPJANKWmPSt3s8BOqEIXGZoFNWRJT731xf5sr1M=";
+    hash = "sha256-EwilbkL1cMH8l63Cm5eikVKc+YndsYsaYJxhCNJgz6M=";
   };
 
-  cargoHash = "sha256-y3Sv3JWg252XbuIqEioNagaQ99Vr9x1OfrFC6Jl4kSY=";
+  cargoHash = "sha256-f/pFWlLxQebzawDdHj3UtpT5Kq9a6fm+tAssqg8ibdo=";
 
   nativeBuildInputs = [
     pkg-config
