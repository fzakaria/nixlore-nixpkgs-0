From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-qemu: 0-unstable-2026-03-24 -> 0-unstable-2026-11-26
Date: Wed, 02 Dec 2026 04:07:39 +0000
Message-ID: <596413.patch.fdd07eb282bc@nixpkgs.nixlore.dev>
In-Reply-To: <596413@nixpkgs.nixlore.dev>
References: <596413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596413/commits/fdd07eb282bc549ae221ce8c56fcc68051e755a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canokey-qemu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index 039567861ab7..7822abd0b8f4 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -9,15 +9,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "canokey-qemu";
-  version = "0-unstable-2026-03-24";
-  rev = "41044ec17ddb835b3e5acb385a2e429aa74af627";
+  version = "0-unstable-2026-11-26";
+  rev = "b42f764e08e2eeb1388169805031fe582fd7482f";
 
   src = fetchFromGitHub {
     owner = "canokeys";
     repo = "canokey-qemu";
     inherit (finalAttrs) rev;
     fetchSubmodules = true;
-    hash = "sha256-eunhMRp3HJ80kCCZbiMGNjA9b0uUMzOsSeNh61d1iJU=";
+    hash = "sha256-FrRuWnhRwCa6X5Eiu6PovR5OIm2cvCfZDFTtmGS3sLY=";
   };
 
   postPatch = ''
