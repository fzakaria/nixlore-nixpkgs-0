From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installFonts: install pcf.gz
Date: Sun, 26 Apr 2026 00:58:53 +0000
Message-ID: <513541.patch.6bbf6293ea16@nixpkgs.nixlore.dev>
In-Reply-To: <513541@nixpkgs.nixlore.dev>
References: <513541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513541/commits/6bbf6293ea1687096e9e0d43fae64826e16c99c4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/install-fonts.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
index 2e63cd75f0a5..46909fe83c03 100644
--- a/pkgs/build-support/setup-hooks/install-fonts.sh
+++ b/pkgs/build-support/setup-hooks/install-fonts.sh
@@ -46,6 +46,7 @@ installFonts() {
   installFont 'bdf' "$out/share/fonts/misc"
   installFont 'pcf' "$out/share/fonts/misc"
   installFont 'otb' "$out/share/fonts/misc"
+  installFont 'pcf.gz' "$out/share/fonts/misc"
   installFont 'psf' "$out/share/consolefonts"
   installFont 'psfu' "$out/share/consolefonts"
 
