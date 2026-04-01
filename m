From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installFontsHook: install some more font formats
Date: Wed, 01 Apr 2026 10:26:43 +0000
Message-ID: <505659.patch.aba74a905454@nixpkgs.nixlore.dev>
In-Reply-To: <505659@nixpkgs.nixlore.dev>
References: <505659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505659/commits/aba74a9054540570e66cc7ca4a0a399afd80fdf7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for installing type1 fonts and their support files, OpenType-collections and x11 specific formats.
---
 pkgs/build-support/setup-hooks/install-fonts.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
index 619a11fc6ccb..27f9aeb82cd6 100644
--- a/pkgs/build-support/setup-hooks/install-fonts.sh
+++ b/pkgs/build-support/setup-hooks/install-fonts.sh
@@ -38,7 +38,13 @@ installFonts() {
   installFont 'ttf' "$out/share/fonts/truetype"
   installFont 'ttc' "$out/share/fonts/truetype"
   installFont 'otf' "$out/share/fonts/opentype"
+  installFont 'otc' "$out/share/fonts/opentype"
+  installFont 'pfa' "$out/share/fonts/type1"
+  installFont 'pfb' "$out/share/fonts/type1"
+  installFont 'pfm' "$out/share/fonts/type1"
+  installFont 'afm' "$out/share/fonts/type1"
   installFont 'bdf' "$out/share/fonts/misc"
+  installFont 'pcf' "$out/share/fonts/misc"
   installFont 'otb' "$out/share/fonts/misc"
   installFont 'psf' "$out/share/consolefonts"
   installFont 'psfu' "$out/share/consolefonts"
