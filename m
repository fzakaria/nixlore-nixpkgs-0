From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zola: 0.23.4 -> 0.23.6
Date: Sun, 13 Sep 2026 07:27:01 +0000
Message-ID: <562808.patch.964d20e0aaee@nixpkgs.nixlore.dev>
In-Reply-To: <562808@nixpkgs.nixlore.dev>
References: <562808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562808/commits/964d20e0aaee3c0b08c77cf2118448fdac43b357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zola/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
index cdb8425061f0..dc74dd045a8f 100644
--- a/pkgs/by-name/zo/zola/package.nix
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zola";
-  version = "0.23.4";
+  version = "0.23.6";
 
   src = fetchFromGitHub {
     owner = "getzola";
     repo = "zola";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9lSl4/vM+mO2YQA1uq6knVZ6uENhxPPjJ9a8z2A5aRc=";
+    hash = "sha256-MJfxJ1Lh6V4fOw8HDjIZvMwHYu9DaGmxHLs3p+qt97w=";
   };
 
-  cargoHash = "sha256-LsnnX8zyyJexmc+aGiI3Lwbrb/rjtKiL15CSM/cEFOY=";
+  cargoHash = "sha256-Pj3qMAtsEFcd47F2ecYO/Dr0Ht+hSrhEH6IhjUvhMKM=";
 
   nativeBuildInputs = [
     pkg-config
