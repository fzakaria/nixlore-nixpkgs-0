From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-tower: 0.2.3 -> 0.2.101
Date: Sun, 21 Jun 2026 00:51:01 +0000
Message-ID: <533782.patch.d9d883eddcc8@nixpkgs.nixlore.dev>
In-Reply-To: <533782@nixpkgs.nixlore.dev>
References: <533782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533782/commits/d9d883eddcc8607d2e5dbcd7802d0488a33a04c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-tower/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tau-tower/package.nix b/pkgs/by-name/ta/tau-tower/package.nix
index 8aae671f4cec..78a99287b9fe 100644
--- a/pkgs/by-name/ta/tau-tower/package.nix
+++ b/pkgs/by-name/ta/tau-tower/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tau-tower";
-  version = "0.2.3";
+  version = "0.2.101";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tau-org";
     repo = "tau-tower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vbUR2ZfnomUkWdz2xdFReR6B0lzz4dKM88RonAWu994=";
+    hash = "sha256-nfPrxkvb09BkmdxAVy9Ltls01xdIlK6CNnGmtQFBar0=";
   };
 
-  cargoHash = "sha256-Qv97FTiccfQSBI2OBfl31p3oF/JCL/+UXkK+owuByDY=";
+  cargoHash = "sha256-btmkUoHZgGbAUOwMlfGn66d8lpDgMthrGRHrcBf8okI=";
 
   nativeBuildInputs = [
     perl
