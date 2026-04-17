From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffstat: 1.68 -> 1.69
Date: Fri, 17 Apr 2026 22:01:53 +0000
Message-ID: <511025.patch.f859ff19386f@nixpkgs.nixlore.dev>
In-Reply-To: <511025@nixpkgs.nixlore.dev>
References: <511025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511025/commits/f859ff19386f327560fc22ee95cae3524739a0b0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://invisible-island.net/diffstat/CHANGES.html#t20260414
---
 pkgs/by-name/di/diffstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffstat/package.nix b/pkgs/by-name/di/diffstat/package.nix
index 3c4ede5b1f66..fb1fc110da25 100644
--- a/pkgs/by-name/di/diffstat/package.nix
+++ b/pkgs/by-name/di/diffstat/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diffstat";
-  version = "1.68";
+  version = "1.69";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/diffstat/diffstat-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/diffstat/diffstat-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-ifkpSorHT8728bmsQI9D6+340gjj7+C5m0rMFtxlgsc=";
+    hash = "sha256-uwJGQHL3ad2YMv2ZlSZzTJDrTWb7VtU1FUCnUMiKd/Y=";
   };
 
   buildInputs = [ zstd ];
