From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0.1.0-unstable-2026-08-07 -> 0.1.0-unstable-2026-11-26
Date: Tue, 01 Dec 2026 05:18:00 +0000
Message-ID: <595947.patch.65d1047cb108@nixpkgs.nixlore.dev>
In-Reply-To: <595947@nixpkgs.nixlore.dev>
References: <595947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595947/commits/65d1047cb1083695c12bb049bcc249aa5429b77b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgtcalc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index 1afa1715a64e..c8f7e65cbffe 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgtcalc";
-  version = "0.1.0-unstable-2026-08-07";
+  version = "0.1.0-unstable-2026-11-26";
 
   src = fetchFromGitHub {
     owner = "mattjgalloway";
     repo = "cgtcalc";
-    rev = "29adf5bf39f870d4098bc828f356864190e41969";
-    hash = "sha256-koyvaeJSbhql7ERuJY6EBRTtT3MCYS6Sp+XANJmvMms=";
+    rev = "274469630b2d0c7e7c875321731c440edf97d97f";
+    hash = "sha256-puop8lWi11bPodsDV+kdsss0YTwvJtDvt4yFPoKHNRY=";
   };
   nativeBuildInputs = [
     swift
