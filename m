From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pihole-ftl: 6.8 -> 6.9
Date: Thu, 12 Nov 2026 13:31:53 +0000
Message-ID: <587199.patch.fc5e236dc98b@nixpkgs.nixlore.dev>
In-Reply-To: <587199@nixpkgs.nixlore.dev>
References: <587199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587199/commits/fc5e236dc98b507f3c429622e74fbd7529f5f68e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pi-hole/FTL/compare/v6.8...v6.9

Changelog: https://github.com/pi-hole/FTL/releases/tag/v6.9
---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 2db24cde5ef4..d3b0fc79db1c 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pihole-ftl";
-  version = "6.8";
+  version = "6.9";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
     repo = "FTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KQiQ4qsUSvHGVEGAzNeCG4hcDVRDtJhW8+vNYN75LAY=";
+    hash = "sha256-m4nNczkxdsWtOPxDlRtXWVTChBZaDkvO6vjkCKxCGqM=";
   };
 
   nativeBuildInputs = [
