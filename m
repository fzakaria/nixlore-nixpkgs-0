From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.45.4 -> 1.45.7
Date: Thu, 19 Nov 2026 22:49:17 +0000
Message-ID: <590645.patch.ed377bfd17a7@nixpkgs.nixlore.dev>
In-Reply-To: <590645@nixpkgs.nixlore.dev>
References: <590645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590645/commits/ed377bfd17a73d69b6135069cecfb104f0f7d5a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.wikimedia.org/hyperkitty/list/mediawiki-announce@lists.wikimedia.org/thread/LHSEHQXIZ6RE63D7NIOEREQXB26JJLLE/
https://lists.wikimedia.org/hyperkitty/list/mediawiki-announce@lists.wikimedia.org/thread/4WXGIT3HVZ7QSELSPT6BX7XUFM6UMW2D/

Fixes:
1.45.7
CVE-2026-132657, CVE-2026-132670, CVE-2026-132671, CVE-2026-132672,
CVE-2026-132673, CVE-2026-132674, CVE-2026-132675, CVE-2026-132676,
CVE-2026-132677, CVE-2026-132680, CVE-2026-132681, CVE-2026-132682,
CVE-2026-132685, CVE-2026-132686, CVE-2026-132687, CVE-2026-132688,
CVE-2026-132693, CVE-2026-132694, CVE-2026-132696, CVE-2026-132706,
CVE-2026-132707, CVE-2026-132708, CVE-2026-132709, CVE-2026-132710,
CVE-2026-132711, CVE-2026-132712, CVE-2026-132713, CVE-2026-132714,
CVE-2026-132715, CVE-2026-132717, CVE-2026-132718, CVE-2026-132719,
CVE-2026-132720, CVE-2026-132726, CVE-2026-132728, CVE-2026-132730,
CVE-2026-132735, CVE-2026-132736,

1.45.5
CVE-2026-102966, CVE-2026-102967, CVE-2026-102968, CVE-2026-102969,
CVE-2026-102970, CVE-2026-102971, CVE-2026-102972, CVE-2026-102973,
CVE-2026-102975, CVE-2026-102974, CVE-2026-102977
---
 pkgs/by-name/me/mediawiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index 0b8a4444421c..e6cfb3826750 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.45.4";
+  version = "1.45.7";
 
   src = fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${lib.versions.majorMinor version}/mediawiki-${version}.tar.gz";
-    hash = "sha256-y3yCRGjrWlEacvCOYpHQncivEuCg/9wlMu4/drsMrXw=";
+    hash = "sha256-YiRCbF50nrpBKOcM+MnC0lRhO08OJcC7Yws6MaA+bZM=";
   };
 
   postPatch = ''
