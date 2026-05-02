From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] openmeters: 1.17.0 -> 1.17.1
Date: Sat, 02 May 2026 12:15:01 +0000
Message-ID: <515858.patch.68365d32989b@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/68365d32989bc32f55e6c88a8b62caa30d6ebfb6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmeters/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
index 70ff5374a34e..6991e392681e 100644
--- a/pkgs/by-name/op/openmeters/package.nix
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openmeters";
-  version = "1.17.0";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "httpsworldview";
     repo = "openmeters";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ozcuPjQS8NWNtfeTrVXkPTfNGZARfuvHD5VCxMH+/8=";
+    hash = "sha256-MPAf01SKZ8X721G6nzYba+AJAyqGYAn0BnF2i4g2qds=";
   };
 
-  cargoHash = "sha256-yjCiCbHtsFxaWk4ZoVDw5BAgpv8KfzFhLFOIaWkjxNk=";
+  cargoHash = "sha256-pgO/wrjr3JXVSr4bzQqPAD5V7dYMVcZM3Hm0olF4EF8=";
 
   nativeBuildInputs = [
     pkg-config
