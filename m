From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: Use the OR compound license expression
Date: Mon, 28 Sep 2026 23:14:06 +0000
Message-ID: <568049.patch.0f90372bd431@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049/commits/0f90372bd431e906dac63157f896fc7b35cef558
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit replaces every use of '# or' in a license list with the
lib.licenses.OR compound license constructor.

Assisted-by: claude-opus-5-5
---
 .../extensions/biomejs.biome/default.nix      | 11 ++++----
 .../linphone/bc-mbedtls/default.nix           | 10 ++++---
 .../wasm-bindgen-cli/default.nix              | 10 ++++---
 pkgs/by-name/ag/agate/package.nix             | 11 ++++----
 pkgs/by-name/ar/argc/package.nix              | 11 ++++----
 pkgs/by-name/ba/bat/package.nix               | 10 ++++---
 pkgs/by-name/bi/binocle/package.nix           | 10 ++++---
 pkgs/by-name/bi/binsider/package.nix          | 10 ++++---
 pkgs/by-name/bl/blitz/package.nix             | 12 ++++----
 pkgs/by-name/bo/boa/package.nix               | 10 ++++---
 pkgs/by-name/bu/buck2/package.nix             | 10 ++++---
 pkgs/by-name/c2/c2patool/package.nix          | 10 ++++---
 pkgs/by-name/ca/cached-nix-shell/package.nix  | 11 ++++----
 pkgs/by-name/ca/cargo-about/package.nix       | 10 ++++---
 .../by-name/ca/cargo-all-features/package.nix | 10 ++++---
 pkgs/by-name/ca/cargo-audit/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-auditable/builder.nix   | 10 ++++---
 pkgs/by-name/ca/cargo-cache/package.nix       | 10 ++++---
 .../ca/cargo-clean-recursive/package.nix      | 10 ++++---
 pkgs/by-name/ca/cargo-criterion/package.nix   | 10 ++++---
 pkgs/by-name/ca/cargo-cross/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-deadlinks/package.nix   | 10 ++++---
 pkgs/by-name/ca/cargo-deny/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-dephell/package.nix     | 10 ++++---
 pkgs/by-name/ca/cargo-edit/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-flamegraph/package.nix  | 10 ++++---
 pkgs/by-name/ca/cargo-fund/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-geiger/package.nix      | 10 ++++---
 pkgs/by-name/ca/cargo-generate/package.nix    | 10 ++++---
 pkgs/by-name/ca/cargo-guppy/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-hack/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-limit/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix    | 10 ++++---
 pkgs/by-name/ca/cargo-llvm-lines/package.nix  | 10 ++++---
 pkgs/by-name/ca/cargo-lock/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-mobile2/package.nix     | 10 ++++---
 pkgs/by-name/ca/cargo-msrv/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-ndk/package.nix         | 10 ++++---
 pkgs/by-name/ca/cargo-outdated/package.nix    | 10 ++++---
 pkgs/by-name/ca/cargo-plumbing/package.nix    | 10 ++++---
 pkgs/by-name/ca/cargo-release/package.nix     | 10 ++++---
 .../ca/cargo-semver-checks/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-sort/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-spellcheck/package.nix  | 10 ++++---
 pkgs/by-name/ca/cargo-tally/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-tarpaulin/package.nix   | 10 ++++---
 pkgs/by-name/ca/cargo-tauri/package.nix       | 10 ++++---
 pkgs/by-name/ca/cargo-temp/package.nix        | 10 ++++---
 pkgs/by-name/ca/cargo-toml-lint/package.nix   | 10 ++++---
 pkgs/by-name/ca/cargo-valgrind/package.nix    | 10 ++++---
 pkgs/by-name/ca/cargo-vet/package.nix         | 10 ++++---
 pkgs/by-name/ca/cauwugo/package.nix           | 10 ++++---
 pkgs/by-name/co/code-minimap/package.nix      | 10 ++++---
 pkgs/by-name/co/commit-formatter/package.nix  | 10 ++++---
 pkgs/by-name/co/committed/package.nix         |  4 +--
 pkgs/by-name/co/copyparty/package.nix         |  6 ++--
 pkgs/by-name/cr/crabz/package.nix             | 10 ++++---
 pkgs/by-name/cs/csview/package.nix            | 10 ++++---
 pkgs/by-name/de/detect/package.nix            | 10 ++++---
 pkgs/by-name/di/diskus/package.nix            | 10 ++++---
 pkgs/by-name/do/dotslash/package.nix          | 10 ++++---
 pkgs/by-name/du/dufs/package.nix              | 10 ++++---
 pkgs/by-name/el/elan/package.nix              | 10 ++++---
 pkgs/by-name/es/esp-generate/package.nix      | 10 ++++---
 pkgs/by-name/es/espflash/package.nix          | 10 ++++---
 pkgs/by-name/ev/evtx/package.nix              | 10 ++++---
 pkgs/by-name/fa/faketty/package.nix           | 10 ++++---
 pkgs/by-name/fd/fd/package.nix                | 10 ++++---
 pkgs/by-name/fl/flip-link/package.nix         | 10 ++++---
 pkgs/by-name/fr/frawk/package.nix             | 10 ++++---
 pkgs/by-name/fr/french-numbers/package.nix    | 10 ++++---
 pkgs/by-name/fs/fst/package.nix               | 10 ++++---
 pkgs/by-name/ge/gel/package.nix               | 11 ++++----
 pkgs/by-name/ge/gex/package.nix               | 10 ++++---
 pkgs/by-name/gi/gitoxide/package.nix          | 10 ++++---
 pkgs/by-name/gp/gprolog/package.nix           | 10 ++++---
 pkgs/by-name/gp/gptman/package.nix            | 10 ++++---
 pkgs/by-name/gr/graphql-client/package.nix    | 10 ++++---
 pkgs/by-name/hc/hck/package.nix               | 10 ++++---
 pkgs/by-name/hi/hidapi/package.nix            | 10 ++++---
 pkgs/by-name/hu/hunspell/dictionaries.nix     | 10 ++++---
 pkgs/by-name/hy/hyperfine/package.nix         | 10 ++++---
 pkgs/by-name/im/imagineer/package.nix         | 10 ++++---
 pkgs/by-name/ju/jumpy/package.nix             | 16 +++++++----
 pkgs/by-name/la/lalrpop/package.nix           | 10 ++++---
 pkgs/by-name/ld/ldproxy/package.nix           | 10 ++++---
 pkgs/by-name/li/libbpf/package.nix            | 10 ++++---
 pkgs/by-name/li/libpwquality/package.nix      | 11 ++++----
 pkgs/by-name/ls/lscolors/package.nix          | 10 ++++---
 pkgs/by-name/ma/mandown/package.nix           | 10 ++++---
 pkgs/by-name/ma/martin/package.nix            | 10 ++++---
 pkgs/by-name/ma/maturin/package.nix           | 10 ++++---
 pkgs/by-name/mb/mbedtls/generic.nix           |  4 +--
 pkgs/by-name/md/mdbook-pandoc/package.nix     | 11 ++++----
 pkgs/by-name/mh/mhost/package.nix             | 10 ++++---
 pkgs/by-name/mi/millet/package.nix            |  4 +--
 pkgs/by-name/mi/miniaudio/package.nix         | 10 ++++---
 pkgs/by-name/ni/nixtract/package.nix          | 10 ++++---
 pkgs/by-name/no/nomino/package.nix            | 10 ++++---
 pkgs/by-name/ns/nsh/package.nix               |  4 +--
 pkgs/by-name/nt/ntpd-rs/package.nix           | 10 ++++---
 pkgs/by-name/oc/oci-cli/package.nix           | 10 ++++---
 pkgs/by-name/pa/panamax/package.nix           | 10 ++++---
 pkgs/by-name/pa/pandoc-katex/package.nix      | 10 ++++---
 pkgs/by-name/pa/pastel/package.nix            | 10 ++++---
 pkgs/by-name/pi/pike/package.nix              | 28 +++++++++----------
 pkgs/by-name/po/pomsky/package.nix            | 10 ++++---
 pkgs/by-name/pq/pqrs/package.nix              | 10 ++++---
 pkgs/by-name/pr/precious/package.nix          | 10 ++++---
 pkgs/by-name/pr/probe-rs-tools/package.nix    | 10 ++++---
 pkgs/by-name/pr/proximity-sort/package.nix    | 10 ++++---
 pkgs/by-name/ps/psw/package.nix               | 10 ++++---
 pkgs/by-name/qs/qsv/package.nix               | 11 ++++----
 pkgs/by-name/ra/radicle-tui/package.nix       | 10 ++++---
 pkgs/by-name/ra/ravedude/package.nix          | 10 ++++---
 pkgs/by-name/re/reddsaver/package.nix         | 10 ++++---
 pkgs/by-name/rg/rgx/package.nix               | 10 ++++---
 pkgs/by-name/rh/rhino/package.nix             | 10 ++++---
 pkgs/by-name/ri/ripgrep/package.nix           | 10 ++++---
 pkgs/by-name/ro/roogle/package.nix            | 10 ++++---
 pkgs/by-name/ro/rosenpass/package.nix         | 10 ++++---
 pkgs/by-name/rs/rsass/package.nix             | 10 ++++---
 pkgs/by-name/ru/rust-audit-info/package.nix   | 10 ++++---
 pkgs/by-name/ru/rust-script/package.nix       | 10 ++++---
 pkgs/by-name/rv/rvvm/package.nix              | 10 ++++---
 pkgs/by-name/se/sea-orm-cli/package.nix       | 10 ++++---
 pkgs/by-name/sf/sfz/package.nix               | 10 ++++---
 pkgs/by-name/si/silicon/package.nix           | 10 ++++---
 pkgs/by-name/sn/sniffnet/package.nix          | 10 ++++---
 pkgs/by-name/st/star-history/package.nix      | 10 ++++---
 pkgs/by-name/st/static-web-server/package.nix | 10 ++++---
 pkgs/by-name/st/steam-acf/package.nix         | 10 ++++---
 pkgs/by-name/su/suckit/package.nix            | 10 ++++---
 pkgs/by-name/sv/svdtools/package.nix          | 10 ++++---
 pkgs/by-name/ta/tahoe-lafs/package.nix        |  4 +--
 pkgs/by-name/te/texture-synthesis/package.nix | 10 ++++---
 pkgs/by-name/to/tokei/package.nix             | 10 ++++---
 pkgs/by-name/to/toml2nix/package.nix          | 10 ++++---
 pkgs/by-name/tr/trashy/package.nix            | 10 ++++---
 pkgs/by-name/ty/typeshare/package.nix         | 10 ++++---
 pkgs/by-name/ty/typos/package.nix             | 10 ++++---
 pkgs/by-name/vi/vivid/package.nix             | 10 ++++---
 pkgs/by-name/wa/wasm-pack/package.nix         | 10 ++++---
 pkgs/by-name/wi/wild-unwrapped/package.nix    |  4 +--
 pkgs/by-name/wo/worker-build/package.nix      | 10 ++++---
 .../interpreters/ruby/rubygems/default.nix    | 10 ++++---
 .../libqaccessibilityclient/default.nix       | 10 ++++---
 .../libraries/qtfeedback/default.nix          | 10 ++++---
 .../python-modules/adblock/default.nix        | 10 ++++---
 .../python-modules/asyncssh/default.nix       | 10 ++++---
 .../python-modules/bibtexparser/default.nix   | 10 ++++---
 .../python-modules/dtschema/default.nix       | 10 ++++---
 .../python-modules/gemfileparser2/default.nix | 10 ++++---
 .../git-filter-repo/default.nix               | 10 ++++---
 .../python-modules/oci/default.nix            | 10 ++++---
 .../python-modules/oracledb/default.nix       | 10 ++++---
 .../python-modules/pyexiftool/default.nix     | 10 ++++---
 .../python-modules/pypdfium2/default.nix      | 10 ++++---
 .../python-modules/pyroute2/default.nix       | 10 ++++---
 .../python-modules/pyzmq/default.nix          | 10 ++++---
 .../python-modules/simsimd/default.nix        | 11 ++++----
 .../python-modules/testresources/default.nix  | 10 ++++---
 .../python-modules/trio-asyncio/default.nix   | 10 ++++---
 .../python-modules/unasync/default.nix        | 10 ++++---
 .../development/tools/rust/rustup/default.nix | 10 ++++---
 pkgs/top-level/perl-packages.nix              | 20 +++++++------
 166 files changed, 988 insertions(+), 677 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
index 9c0e1cddaf0f..dc01ed64560a 100644
--- a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -29,11 +29,12 @@ vscode-utils.buildVscodeMarketplaceExtension {
     description = "Biome LSP extension for Visual Studio Code";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=biomejs.biome";
     homepage = "https://github.com/biomejs/biome-vscode";
-    license = with lib.licenses; [
-      mit
-      # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
index e262ad151db5..9bd27cf4dc14 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
@@ -73,10 +73,12 @@ stdenv.mkDerivation {
     homepage = "https://gitlab.linphone.org/BC/public/external/mbedtls";
     changelog = "https://gitlab.linphone.org/BC/public/external/mbedtls/-/blob/${rev}/ChangeLog";
     description = "Portable cryptographic and TLS library, formerly known as PolarSSL (Linphone fork)";
-    license = with lib.licenses; [
-      asl20 # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        gpl2Plus
+      ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ naxdy ];
     knownVulnerabilities = [
diff --git a/pkgs/build-support/wasm-bindgen-cli/default.nix b/pkgs/build-support/wasm-bindgen-cli/default.nix
index 9941a7215d1b..f46da44a790c 100644
--- a/pkgs/build-support/wasm-bindgen-cli/default.nix
+++ b/pkgs/build-support/wasm-bindgen-cli/default.nix
@@ -41,10 +41,12 @@ rustPlatform.buildRustPackage {
 
   meta = {
     homepage = "https://wasm-bindgen.github.io/wasm-bindgen/";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     description = "Facilitating high-level interactions between wasm modules and JavaScript";
     maintainers = with lib.maintainers; [
       rizary
diff --git a/pkgs/by-name/ag/agate/package.nix b/pkgs/by-name/ag/agate/package.nix
index fdc28e8dc261..8076dd3f7da4 100644
--- a/pkgs/by-name/ag/agate/package.nix
+++ b/pkgs/by-name/ag/agate/package.nix
@@ -52,11 +52,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       static files. It uses async I/O, and should be quite efficient even when
       running on low-end hardware and serving many concurrent requests.
     '';
-    license = with lib.licenses; [
-      asl20
-      # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ jk ];
   };
 })
diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index f038fec73678..590fc159bab1 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -64,11 +64,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "argc";
     homepage = "https://github.com/sigoden/argc";
     changelog = "https://github.com/sigoden/argc/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit
-      # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
index ef0055f68835..2630c01f0ce9 100644
--- a/pkgs/by-name/ba/bat/package.nix
+++ b/pkgs/by-name/ba/bat/package.nix
@@ -89,10 +89,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cat(1) clone with syntax highlighting and Git integration";
     homepage = "https://github.com/sharkdp/bat";
     changelog = "https://github.com/sharkdp/bat/raw/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "bat";
     maintainers = with lib.maintainers; [
       dywedir
diff --git a/pkgs/by-name/bi/binocle/package.nix b/pkgs/by-name/bi/binocle/package.nix
index d4993437a559..620f7d59db80 100644
--- a/pkgs/by-name/bi/binocle/package.nix
+++ b/pkgs/by-name/bi/binocle/package.nix
@@ -53,10 +53,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "binocle";
     homepage = "https://github.com/sharkdp/binocle";
     changelog = "https://github.com/sharkdp/binocle/releases/tag/v0.3.2";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
index 4bea58d9a076..8247a6afcad3 100644
--- a/pkgs/by-name/bi/binsider/package.nix
+++ b/pkgs/by-name/bi/binsider/package.nix
@@ -28,10 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Analyzer of executables using a terminal user interface";
     homepage = "https://github.com/orhun/binsider";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ samueltardieu ];
     mainProgram = "binsider";
   };
diff --git a/pkgs/by-name/bl/blitz/package.nix b/pkgs/by-name/bl/blitz/package.nix
index 8c5f1c0cc11c..980864761995 100644
--- a/pkgs/by-name/bl/blitz/package.nix
+++ b/pkgs/by-name/bl/blitz/package.nix
@@ -81,11 +81,13 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Fast multi-dimensional array library for C++";
     homepage = "https://sourceforge.net/projects/blitz/";
-    license = with lib.licenses; [
-      artistic2 # or
-      bsd3 # or
-      lgpl3Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        artistic2
+        bsd3
+        lgpl3Plus
+      ];
     platforms = lib.platforms.unix;
     maintainers = [ ];
     longDescription = ''
diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index dff64371d7af..6023a4e50479 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -48,10 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Embeddable and experimental Javascript engine written in Rust";
     homepage = "https://github.com/boa-dev/boa";
     changelog = "https://github.com/boa-dev/boa/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      mit # or
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        unlicense
+      ];
     mainProgram = "boa";
     maintainers = with lib.maintainers; [ iamanaws ];
   };
diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index b0b2f8d12e15..94fc8f0b7f5d 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -136,10 +136,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast, hermetic, multi-language build system";
     homepage = "https://buck2.build";
     changelog = "https://github.com/facebook/buck2/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "buck2";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index f38e364cf02c..66e812aa47c6 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -56,10 +56,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Command line tool for working with C2PA manifests and media assets";
     homepage = "https://github.com/contentauth/c2pa-rs/tree/main/cli";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ ok-nick ];
     mainProgram = "c2patool";
   };
diff --git a/pkgs/by-name/ca/cached-nix-shell/package.nix b/pkgs/by-name/ca/cached-nix-shell/package.nix
index f85523197cfc..1c3a97c2ec34 100644
--- a/pkgs/by-name/ca/cached-nix-shell/package.nix
+++ b/pkgs/by-name/ca/cached-nix-shell/package.nix
@@ -50,11 +50,12 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "cached-nix-shell";
     homepage = "https://github.com/xzfc/cached-nix-shell";
     changelog = "https://github.com/xzfc/cached-nix-shell/releases/tag/v${version}";
-    license = with lib.licenses; [
-      unlicense
-      # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        unlicense
+        mit
+      ];
     maintainers = with lib.maintainers; [ xzfc ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/ca/cargo-about/package.nix b/pkgs/by-name/ca/cargo-about/package.nix
index 5daab0b546bd..b6cf4e260efe 100644
--- a/pkgs/by-name/ca/cargo-about/package.nix
+++ b/pkgs/by-name/ca/cargo-about/package.nix
@@ -33,10 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cargo plugin to generate list of all licenses for a crate";
     homepage = "https://github.com/EmbarkStudios/cargo-about";
     changelog = "https://github.com/EmbarkStudios/cargo-about/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       evanjs
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-all-features/package.nix b/pkgs/by-name/ca/cargo-all-features/package.nix
index a8ff6f785845..8268614de6b3 100644
--- a/pkgs/by-name/ca/cargo-all-features/package.nix
+++ b/pkgs/by-name/ca/cargo-all-features/package.nix
@@ -23,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Cargo subcommand to build and test all feature flag combinations";
     homepage = "https://github.com/frewsxcv/cargo-all-features";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
index e48d3efa5a42..6cd06366a42c 100644
--- a/pkgs/by-name/ca/cargo-audit/package.nix
+++ b/pkgs/by-name/ca/cargo-audit/package.nix
@@ -37,10 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-audit";
     homepage = "https://rustsec.org";
     changelog = "https://github.com/rustsec/rustsec/blob/cargo-audit/v${finalAttrs.version}/cargo-audit/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       basvandijk
       jk
diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
index 1f3034e511c6..80cc950c20e3 100644
--- a/pkgs/by-name/ca/cargo-auditable/builder.nix
+++ b/pkgs/by-name/ca/cargo-auditable/builder.nix
@@ -59,10 +59,12 @@ lib.extendMkDerivation {
         mainProgram = "cargo-auditable";
         homepage = "https://github.com/rust-secure-code/cargo-auditable";
         changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${finalAttrs.version}/cargo-auditable/CHANGELOG.md";
-        license = with lib.licenses; [
-          mit # or
-          asl20
-        ];
+        license =
+          with lib.licenses;
+          OR [
+            mit
+            asl20
+          ];
         maintainers = with lib.maintainers; [ RossSmyth ];
         broken = stdenv.hostPlatform != stdenv.buildPlatform;
       };
diff --git a/pkgs/by-name/ca/cargo-cache/package.nix b/pkgs/by-name/ca/cargo-cache/package.nix
index 6c00cb5ac992..ed4fe2781943 100644
--- a/pkgs/by-name/ca/cargo-cache/package.nix
+++ b/pkgs/by-name/ca/cargo-cache/package.nix
@@ -29,10 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Manage cargo cache (\${CARGO_HOME}, ~/.cargo/), print sizes of dirs and remove dirs selectively";
     mainProgram = "cargo-cache";
     homepage = "https://github.com/matthiaskrgr/cargo-cache";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
index 122cf4f79ed7..fe2646d4feac 100644
--- a/pkgs/by-name/ca/cargo-clean-recursive/package.nix
+++ b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
@@ -29,10 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cleans all projects under specified directory";
     mainProgram = "cargo-clean-recursive";
     homepage = "https://github.com/IgaguriMK/cargo-clean-recursive";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ qubic ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-criterion/package.nix b/pkgs/by-name/ca/cargo-criterion/package.nix
index 72347424766a..5f7603e9307d 100644
--- a/pkgs/by-name/ca/cargo-criterion/package.nix
+++ b/pkgs/by-name/ca/cargo-criterion/package.nix
@@ -21,10 +21,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cargo extension for running Criterion.rs benchmarks";
     mainProgram = "cargo-criterion";
     homepage = "https://github.com/bheisler/cargo-criterion";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       humancalico
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-cross/package.nix b/pkgs/by-name/ca/cargo-cross/package.nix
index 5b302a6b23b4..d4c9b43154f8 100644
--- a/pkgs/by-name/ca/cargo-cross/package.nix
+++ b/pkgs/by-name/ca/cargo-cross/package.nix
@@ -35,10 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Zero setup cross compilation and cross testing";
     homepage = "https://github.com/cross-rs/cross";
     changelog = "https://github.com/cross-rs/cross/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ otavio ];
     mainProgram = "cross";
   };
diff --git a/pkgs/by-name/ca/cargo-deadlinks/package.nix b/pkgs/by-name/ca/cargo-deadlinks/package.nix
index b8d3bc903977..6f95874ddf1e 100644
--- a/pkgs/by-name/ca/cargo-deadlinks/package.nix
+++ b/pkgs/by-name/ca/cargo-deadlinks/package.nix
@@ -35,10 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cargo subcommand to check rust documentation for broken links";
     homepage = "https://github.com/deadlinks/cargo-deadlinks";
     changelog = "https://github.com/deadlinks/cargo-deadlinks/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       newam
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-deny/package.nix b/pkgs/by-name/ca/cargo-deny/package.nix
index 4fef3a52f933..af70549aff85 100644
--- a/pkgs/by-name/ca/cargo-deny/package.nix
+++ b/pkgs/by-name/ca/cargo-deny/package.nix
@@ -39,10 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-deny";
     homepage = "https://github.com/EmbarkStudios/cargo-deny";
     changelog = "https://github.com/EmbarkStudios/cargo-deny/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
       jk
diff --git a/pkgs/by-name/ca/cargo-dephell/package.nix b/pkgs/by-name/ca/cargo-dephell/package.nix
index 6d7c0be31700..8545b6c6ca6a 100644
--- a/pkgs/by-name/ca/cargo-dephell/package.nix
+++ b/pkgs/by-name/ca/cargo-dephell/package.nix
@@ -50,10 +50,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tool to analyze the third-party dependencies imported by a rust crate or rust workspace";
     mainProgram = "cargo-dephell";
     homepage = "https://github.com/mimoo/cargo-dephell";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-edit/package.nix b/pkgs/by-name/ca/cargo-edit/package.nix
index 4a8237b19d36..be281be80b6b 100644
--- a/pkgs/by-name/ca/cargo-edit/package.nix
+++ b/pkgs/by-name/ca/cargo-edit/package.nix
@@ -36,10 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Utility for managing cargo dependencies from the command line";
     homepage = "https://github.com/killercup/cargo-edit";
     changelog = "https://github.com/killercup/cargo-edit/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "cargo-edit";
     maintainers = with lib.maintainers; [
       gerschtli
diff --git a/pkgs/by-name/ca/cargo-flamegraph/package.nix b/pkgs/by-name/ca/cargo-flamegraph/package.nix
index f880f9c15e8e..274d22875ec9 100644
--- a/pkgs/by-name/ca/cargo-flamegraph/package.nix
+++ b/pkgs/by-name/ca/cargo-flamegraph/package.nix
@@ -35,10 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Easy flamegraphs for Rust projects and everything else, without Perl or pipes <3";
     homepage = "https://github.com/flamegraph-rs/flamegraph";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       killercup
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-fund/package.nix b/pkgs/by-name/ca/cargo-fund/package.nix
index fbc89a6ac133..d612248229e5 100644
--- a/pkgs/by-name/ca/cargo-fund/package.nix
+++ b/pkgs/by-name/ca/cargo-fund/package.nix
@@ -39,10 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Discover funding links for your project's dependencies";
     mainProgram = "cargo-fund";
     homepage = "https://github.com/acfoltzer/cargo-fund";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ johntitor ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 152de6fc4e9c..5fe6aee41ea7 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -84,10 +84,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/geiger-rs/cargo-geiger";
     changelog = "https://github.com/geiger-rs/cargo-geiger/blob/cargo-geiger-${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "cargo-geiger";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       evanjs
       gepbird
diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 53f79bffbb7c..4663667c5e67 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -68,10 +68,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-generate";
     homepage = "https://github.com/cargo-generate/cargo-generate";
     changelog = "https://github.com/cargo-generate/cargo-generate/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       turbomack
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
index 5e7a20fa452d..36dc0f448849 100644
--- a/pkgs/by-name/ca/cargo-guppy/package.nix
+++ b/pkgs/by-name/ca/cargo-guppy/package.nix
@@ -42,10 +42,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/guppy-rs/guppy/releases/tag/${finalAttrs.src.tag}";
     description = "Command-line frontend for guppy";
     homepage = "https://github.com/guppy-rs/guppy/tree/main/cargo-guppy";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     mainProgram = "cargo-guppy";
     maintainers = with lib.maintainers; [ hythera ];
   };
diff --git a/pkgs/by-name/ca/cargo-hack/package.nix b/pkgs/by-name/ca/cargo-hack/package.nix
index 09cadc1193e4..c152d54a3f5a 100644
--- a/pkgs/by-name/ca/cargo-hack/package.nix
+++ b/pkgs/by-name/ca/cargo-hack/package.nix
@@ -34,10 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-hack";
     homepage = "https://github.com/taiki-e/cargo-hack";
     changelog = "https://github.com/taiki-e/cargo-hack/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ defelo ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-limit/package.nix b/pkgs/by-name/ca/cargo-limit/package.nix
index e0121e37ba44..df2293d90cd1 100644
--- a/pkgs/by-name/ca/cargo-limit/package.nix
+++ b/pkgs/by-name/ca/cargo-limit/package.nix
@@ -25,10 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Cargo subcommand \"limit\": reduces the noise of compiler messages";
     homepage = "https://github.com/cargo-limit/cargo-limit";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       otavio
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index 89789d3c9106..a2b5fdf6df33 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -90,10 +90,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       tools-preview` or install the `llvm-tools-preview` component using your Nix
       library (e.g. fenix or rust-overlay)
     '';
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       wucke13
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-llvm-lines/package.nix b/pkgs/by-name/ca/cargo-llvm-lines/package.nix
index ab0dd10981b3..0c524f43dd70 100644
--- a/pkgs/by-name/ca/cargo-llvm-lines/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-lines/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-llvm-lines";
     homepage = "https://github.com/dtolnay/cargo-llvm-lines";
     changelog = "https://github.com/dtolnay/cargo-llvm-lines/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-lock/package.nix b/pkgs/by-name/ca/cargo-lock/package.nix
index 83f8182077e8..e79512f17d7d 100644
--- a/pkgs/by-name/ca/cargo-lock/package.nix
+++ b/pkgs/by-name/ca/cargo-lock/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-lock";
     homepage = "https://github.com/rustsec/rustsec/tree/main/cargo-lock";
     changelog = "https://github.com/rustsec/rustsec/blob/cargo-lock/v${finalAttrs.version}/cargo-lock/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-mobile2/package.nix b/pkgs/by-name/ca/cargo-mobile2/package.nix
index 3088375d0529..d1aa9b09aad4 100644
--- a/pkgs/by-name/ca/cargo-mobile2/package.nix
+++ b/pkgs/by-name/ca/cargo-mobile2/package.nix
@@ -48,10 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Rust on mobile made easy";
     homepage = "https://tauri.app/";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ happysalada ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-msrv/package.nix b/pkgs/by-name/ca/cargo-msrv/package.nix
index 98292d8b0159..a81c0aa0cf1b 100644
--- a/pkgs/by-name/ca/cargo-msrv/package.nix
+++ b/pkgs/by-name/ca/cargo-msrv/package.nix
@@ -46,10 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cargo subcommand \"msrv\": assists with finding your minimum supported Rust version (MSRV)";
     mainProgram = "cargo-msrv";
     homepage = "https://github.com/foresterre/cargo-msrv";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       otavio
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-ndk/package.nix b/pkgs/by-name/ca/cargo-ndk/package.nix
index 2748ab265d8e..60ef6beaf749 100644
--- a/pkgs/by-name/ca/cargo-ndk/package.nix
+++ b/pkgs/by-name/ca/cargo-ndk/package.nix
@@ -21,10 +21,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cargo extension for building Android NDK projects";
     mainProgram = "cargo-ndk";
     homepage = "https://github.com/bbqsrc/cargo-ndk";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-outdated/package.nix b/pkgs/by-name/ca/cargo-outdated/package.nix
index 5657a8231f97..8568448ec723 100644
--- a/pkgs/by-name/ca/cargo-outdated/package.nix
+++ b/pkgs/by-name/ca/cargo-outdated/package.nix
@@ -33,10 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-outdated";
     homepage = "https://github.com/kbknapp/cargo-outdated";
     changelog = "https://github.com/kbknapp/cargo-outdated/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-plumbing/package.nix b/pkgs/by-name/ca/cargo-plumbing/package.nix
index 73b5e7e20cdb..16ee3baaf3d9 100644
--- a/pkgs/by-name/ca/cargo-plumbing/package.nix
+++ b/pkgs/by-name/ca/cargo-plumbing/package.nix
@@ -33,10 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Proposed plumbing commands for cargo";
     homepage = "https://github.com/crate-ci/cargo-plumbing";
     changelog = "https://github.com/crate-ci/cargo-plumbing/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       secona
     ];
diff --git a/pkgs/by-name/ca/cargo-release/package.nix b/pkgs/by-name/ca/cargo-release/package.nix
index 59112af82e22..ffd80dbdea06 100644
--- a/pkgs/by-name/ca/cargo-release/package.nix
+++ b/pkgs/by-name/ca/cargo-release/package.nix
@@ -56,10 +56,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-release";
     homepage = "https://github.com/crate-ci/cargo-release";
     changelog = "https://github.com/crate-ci/cargo-release/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       gerschtli
       progrm_jarvis
diff --git a/pkgs/by-name/ca/cargo-semver-checks/package.nix b/pkgs/by-name/ca/cargo-semver-checks/package.nix
index b4a9c4cbd0db..7c6d9da29659 100644
--- a/pkgs/by-name/ca/cargo-semver-checks/package.nix
+++ b/pkgs/by-name/ca/cargo-semver-checks/package.nix
@@ -64,10 +64,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-semver-checks";
     homepage = "https://github.com/obi1kenobi/cargo-semver-checks";
     changelog = "https://github.com/obi1kenobi/cargo-semver-checks/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
       chrjabs
diff --git a/pkgs/by-name/ca/cargo-sort/package.nix b/pkgs/by-name/ca/cargo-sort/package.nix
index 3c7b2226f105..9d4e5c221d23 100644
--- a/pkgs/by-name/ca/cargo-sort/package.nix
+++ b/pkgs/by-name/ca/cargo-sort/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-sort";
     homepage = "https://github.com/devinr528/cargo-sort";
     changelog = "https://github.com/devinr528/cargo-sort/blob/v${finalAttrs.version}/changelog.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 664b2660fb8f..751182a5553e 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -35,10 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-spellcheck";
     homepage = "https://github.com/drahnr/cargo-spellcheck";
     changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       newam
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index 34f43e979128..f672bbe62b68 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-tally";
     homepage = "https://github.com/dtolnay/cargo-tally";
     changelog = "https://github.com/dtolnay/cargo-tally/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-tarpaulin/package.nix b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
index f13cc5dca1bd..827d8ca9caec 100644
--- a/pkgs/by-name/ca/cargo-tarpaulin/package.nix
+++ b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
@@ -48,10 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-tarpaulin";
     homepage = "https://github.com/xd009642/tarpaulin";
     changelog = "https://github.com/xd009642/tarpaulin/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       hugoreeves
       progrm_jarvis
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 94daeb291595..06dcfe4ec257 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -83,10 +83,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Build smaller, faster, and more secure desktop applications with a web frontend";
     homepage = "https://tauri.app/";
     changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-cli-v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       getchoo
       happysalada
diff --git a/pkgs/by-name/ca/cargo-temp/package.nix b/pkgs/by-name/ca/cargo-temp/package.nix
index b75b5bdaddc1..871cb458d32e 100644
--- a/pkgs/by-name/ca/cargo-temp/package.nix
+++ b/pkgs/by-name/ca/cargo-temp/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-temp";
     homepage = "https://github.com/yozhgoor/cargo-temp";
     changelog = "https://github.com/yozhgoor/cargo-temp/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/ca/cargo-toml-lint/package.nix b/pkgs/by-name/ca/cargo-toml-lint/package.nix
index c92fe46f4cb7..78b155ee206a 100644
--- a/pkgs/by-name/ca/cargo-toml-lint/package.nix
+++ b/pkgs/by-name/ca/cargo-toml-lint/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cargo-toml-lint";
     homepage = "https://github.com/fuellabs/cargo-toml-lint";
     changelog = "https://github.com/fuellabs/cargo-toml-lint/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       mitchmindtree
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-valgrind/package.nix b/pkgs/by-name/ca/cargo-valgrind/package.nix
index 94d0e9e45e0d..341c780fa01e 100644
--- a/pkgs/by-name/ca/cargo-valgrind/package.nix
+++ b/pkgs/by-name/ca/cargo-valgrind/package.nix
@@ -47,10 +47,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = ''Cargo subcommand "valgrind": runs valgrind and collects its output in a helpful manner'';
     mainProgram = "cargo-valgrind";
     homepage = "https://github.com/jfrimmel/cargo-valgrind";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       otavio
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cargo-vet/package.nix b/pkgs/by-name/ca/cargo-vet/package.nix
index 8cc57a8217d7..3ba733d163d5 100644
--- a/pkgs/by-name/ca/cargo-vet/package.nix
+++ b/pkgs/by-name/ca/cargo-vet/package.nix
@@ -28,10 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mozilla/cargo-vet/releases/tag/v${finalAttrs.version}";
     mainProgram = "cargo-vet";
     homepage = "https://mozilla.github.io/cargo-vet";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       jk
       matthiasbeyer
diff --git a/pkgs/by-name/ca/cauwugo/package.nix b/pkgs/by-name/ca/cauwugo/package.nix
index cafe3a1b5fec..7361c98e687e 100644
--- a/pkgs/by-name/ca/cauwugo/package.nix
+++ b/pkgs/by-name/ca/cauwugo/package.nix
@@ -31,10 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Alternative cargo frontend that implements dynamic shell completion for usual cargo commands";
     mainProgram = "cauwugo";
     homepage = "https://github.com/pacak/bpaf/tree/master/bpaf_cauwugo";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/code-minimap/package.nix b/pkgs/by-name/co/code-minimap/package.nix
index 3f9eff202031..80df479fe7da 100644
--- a/pkgs/by-name/co/code-minimap/package.nix
+++ b/pkgs/by-name/co/code-minimap/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "High performance code minimap render";
     homepage = "https://github.com/wfxr/code-minimap";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ bsima ];
     mainProgram = "code-minimap";
   };
diff --git a/pkgs/by-name/co/commit-formatter/package.nix b/pkgs/by-name/co/commit-formatter/package.nix
index df2dd6945431..f8dc4b25c864 100644
--- a/pkgs/by-name/co/commit-formatter/package.nix
+++ b/pkgs/by-name/co/commit-formatter/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "CLI tool to help you write git commit";
     homepage = "https://github.com/Eliot00/commit-formatter";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ elliot ];
     mainProgram = "git-cf";
   };
diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 2480611315fc..2d0d4cf87f4d 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -46,8 +46,8 @@ rustPlatform.buildRustPackage {
     changelog = "https://github.com/crate-ci/committed/blob/v${version}/CHANGELOG.md";
     description = "Nitpicking commit history since beabf39";
     mainProgram = "committed";
-    license = [
-      lib.licenses.asl20 # or
+    license = lib.licenses.OR [
+      lib.licenses.asl20
       lib.licenses.mit
     ];
     maintainers = [ lib.maintainers.pigeonf ];
diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index f719df5b1cfc..7d5f49ba0b65 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -137,8 +137,8 @@ python3Packages.buildPythonApplication rec {
           # https://github.com/codemirror/codemirror5
           codemirror = lib.licenses.mit;
           # https://github.com/cure53/DOMPurify
-          dompurify = [
-            asl20 # or
+          dompurify = OR [
+            asl20
             mpl20
           ];
           # https://github.com/FortAwesome/Font-Awesome
@@ -162,7 +162,7 @@ python3Packages.buildPythonApplication rec {
           lib.unique
         ];
       in
-      res;
+      lib.licenses.AND res;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       # the javascript deps come pre-built
diff --git a/pkgs/by-name/cr/crabz/package.nix b/pkgs/by-name/cr/crabz/package.nix
index 24b873ac4660..3b30f544f28e 100644
--- a/pkgs/by-name/cr/crabz/package.nix
+++ b/pkgs/by-name/cr/crabz/package.nix
@@ -31,10 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cross platform, fast, compression and decompression tool";
     homepage = "https://github.com/sstadick/crabz";
     changelog = "https://github.com/sstadick/crabz/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      unlicense # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        unlicense
+        mit
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "crabz";
   };
diff --git a/pkgs/by-name/cs/csview/package.nix b/pkgs/by-name/cs/csview/package.nix
index 7ac06a305abc..0c030ad02761 100644
--- a/pkgs/by-name/cs/csview/package.nix
+++ b/pkgs/by-name/cs/csview/package.nix
@@ -29,10 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "csview";
     homepage = "https://github.com/wfxr/csview";
     changelog = "https://github.com/wfxr/csview/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/de/detect/package.nix b/pkgs/by-name/de/detect/package.nix
index df30fccdcbb7..baa3d002a101 100644
--- a/pkgs/by-name/de/detect/package.nix
+++ b/pkgs/by-name/de/detect/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Expression-based file search combining name, content, metadata, and structured data predicates";
     homepage = "https://github.com/inanna-malick/detect/";
     changelog = "https://github.com/inanna-malick/detect/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ lilyball ];
     mainProgram = "detect";
   };
diff --git a/pkgs/by-name/di/diskus/package.nix b/pkgs/by-name/di/diskus/package.nix
index dd7d289208ce..0f0d4a712118 100644
--- a/pkgs/by-name/di/diskus/package.nix
+++ b/pkgs/by-name/di/diskus/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Minimal, fast alternative to 'du -sh'";
     homepage = "https://github.com/sharkdp/diskus";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
     longDescription = ''
diff --git a/pkgs/by-name/do/dotslash/package.nix b/pkgs/by-name/do/dotslash/package.nix
index 50886608da9c..5bfd879f5145 100644
--- a/pkgs/by-name/do/dotslash/package.nix
+++ b/pkgs/by-name/do/dotslash/package.nix
@@ -38,10 +38,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       your developers seamlessly get the tools they need, ensuring consistent
       builds across platforms.
     '';
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "dotslash";
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index 6388bdf74ef3..a241bbe6c87e 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -48,10 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "dufs";
     homepage = "https://github.com/sigoden/dufs";
     changelog = "https://github.com/sigoden/dufs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       font44
       holymonson
diff --git a/pkgs/by-name/el/elan/package.nix b/pkgs/by-name/el/elan/package.nix
index e67c6c7ccf19..dd206d1e7929 100644
--- a/pkgs/by-name/el/elan/package.nix
+++ b/pkgs/by-name/el/elan/package.nix
@@ -85,10 +85,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Small tool to manage your installations of the Lean theorem prover";
     homepage = "https://github.com/leanprover/elan";
     changelog = "https://github.com/leanprover/elan/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     mainProgram = "elan";
   };
diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
index 8c285059583a..a52c664cf312 100644
--- a/pkgs/by-name/es/esp-generate/package.nix
+++ b/pkgs/by-name/es/esp-generate/package.nix
@@ -23,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Template generation tool to create no_std applications targeting Espressif's chips";
     homepage = "https://github.com/esp-rs/esp-generate";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.eymeric ];
   };
 })
diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
index 8b6d641e43ee..54b15233d5d7 100644
--- a/pkgs/by-name/es/espflash/package.nix
+++ b/pkgs/by-name/es/espflash/package.nix
@@ -51,10 +51,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/esp-rs/espflash";
     changelog = "https://github.com/esp-rs/espflash/blob/v${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "espflash";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ matthiasbeyer ];
   };
 })
diff --git a/pkgs/by-name/ev/evtx/package.nix b/pkgs/by-name/ev/evtx/package.nix
index cc3487e4cc17..c8f8ae714cc5 100644
--- a/pkgs/by-name/ev/evtx/package.nix
+++ b/pkgs/by-name/ev/evtx/package.nix
@@ -33,10 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Parser for the Windows XML Event Log (EVTX) format";
     homepage = "https://github.com/omerbenamram/evtx";
     changelog = "https://github.com/omerbenamram/evtx/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "evtx_dump";
   };
diff --git a/pkgs/by-name/fa/faketty/package.nix b/pkgs/by-name/fa/faketty/package.nix
index 040dd0981080..8c710043b0c2 100644
--- a/pkgs/by-name/fa/faketty/package.nix
+++ b/pkgs/by-name/fa/faketty/package.nix
@@ -23,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Wrapper to execute a command in a pty, even if redirecting the output";
     homepage = "https://github.com/dtolnay/faketty";
     changelog = "https://github.com/dtolnay/faketty/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "faketty";
   };
diff --git a/pkgs/by-name/fd/fd/package.nix b/pkgs/by-name/fd/fd/package.nix
index 658fd9e94f57..398a5b82517b 100644
--- a/pkgs/by-name/fd/fd/package.nix
+++ b/pkgs/by-name/fd/fd/package.nix
@@ -58,10 +58,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/sharkdp/fd";
     changelog = "https://github.com/sharkdp/fd/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       dywedir
       ma27
diff --git a/pkgs/by-name/fl/flip-link/package.nix b/pkgs/by-name/fl/flip-link/package.nix
index be395f94f197..5db97f68f19b 100644
--- a/pkgs/by-name/fl/flip-link/package.nix
+++ b/pkgs/by-name/fl/flip-link/package.nix
@@ -44,10 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "flip-link";
     homepage = "https://github.com/knurling-rs/flip-link";
     changelog = "https://github.com/knurling-rs/flip-link/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       FlorianFranzen
       newam
diff --git a/pkgs/by-name/fr/frawk/package.nix b/pkgs/by-name/fr/frawk/package.nix
index b8c298ccc996..5f25e99c0623 100644
--- a/pkgs/by-name/fr/frawk/package.nix
+++ b/pkgs/by-name/fr/frawk/package.nix
@@ -54,10 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Small programming language for writing short programs processing textual data";
     mainProgram = "frawk";
     homepage = "https://github.com/ezrosent/frawk";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fr/french-numbers/package.nix b/pkgs/by-name/fr/french-numbers/package.nix
index a5ba539ac20f..9c8734a11290 100644
--- a/pkgs/by-name/fr/french-numbers/package.nix
+++ b/pkgs/by-name/fr/french-numbers/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Represent numbers in French language";
     homepage = "https://github.com/evenfurther/french-numbers";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "french-numbers";
     maintainers = with lib.maintainers; [ samueltardieu ];
   };
diff --git a/pkgs/by-name/fs/fst/package.nix b/pkgs/by-name/fs/fst/package.nix
index 82a62f134e5a..d42f3b561181 100644
--- a/pkgs/by-name/fs/fst/package.nix
+++ b/pkgs/by-name/fs/fst/package.nix
@@ -34,10 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Represent large sets and maps compactly with finite state transducers";
     mainProgram = "fst";
     homepage = "https://github.com/BurntSushi/fst";
-    license = with lib.licenses; [
-      unlicense # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        unlicense
+        mit
+      ];
     maintainers = with lib.maintainers; [ rmcgibbo ];
   };
 })
diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
index 69f1120e93f1..f367868f9c92 100644
--- a/pkgs/by-name/ge/gel/package.nix
+++ b/pkgs/by-name/ge/gel/package.nix
@@ -69,11 +69,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Gel cli";
     homepage = "https://docs.geldata.com/reference/cli";
     changelog = "https://github.com/geldata/gel-cli/compare/v7.7.0...v7.10.2";
-    license = with lib.licenses; [
-      asl20
-      # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       ahirner
       kirillrdy
diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 71d950b68b80..54fb668d63cc 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -39,10 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
     homepage = "https://codeberg.org/Piturnah/gex";
     changelog = "https://codeberg.org/Piturnah/gex/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       azd325
       bot-wxt1221
diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 5f7c89f1e744..496506b07499 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -56,10 +56,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line application for interacting with git repositories";
     homepage = "https://github.com/GitoxideLabs/gitoxide";
     changelog = "https://github.com/GitoxideLabs/gitoxide/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ hythera ];
     # NB: `ein` is also provided by this package, but `nix run
     # nixpkgs#gitoxide` doesn't work at all without this set.
diff --git a/pkgs/by-name/gp/gprolog/package.nix b/pkgs/by-name/gp/gprolog/package.nix
index e9d884fb1ed8..9015811f8607 100644
--- a/pkgs/by-name/gp/gprolog/package.nix
+++ b/pkgs/by-name/gp/gprolog/package.nix
@@ -46,10 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.gnu.org/software/gprolog/";
     description = "GNU Prolog, a free Prolog compiler with constraint solving over finite domains";
-    license = with lib.licenses; [
-      lgpl3Plus # and/or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Plus
+        gpl2Plus
+      ];
 
     longDescription = ''
       GNU Prolog is a free Prolog compiler with constraint solving
diff --git a/pkgs/by-name/gp/gptman/package.nix b/pkgs/by-name/gp/gptman/package.nix
index 8b8c44f4023c..6eab04f97597 100644
--- a/pkgs/by-name/gp/gptman/package.nix
+++ b/pkgs/by-name/gp/gptman/package.nix
@@ -32,10 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "GPT manager that allows you to copy partitions from one disk to another and more";
     homepage = "https://github.com/rust-disk-partition-management/gptman";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ akshgpt7 ];
     mainProgram = "gptman";
   };
diff --git a/pkgs/by-name/gr/graphql-client/package.nix b/pkgs/by-name/gr/graphql-client/package.nix
index e20fddbe3d4c..1237eedcc7d8 100644
--- a/pkgs/by-name/gr/graphql-client/package.nix
+++ b/pkgs/by-name/gr/graphql-client/package.nix
@@ -29,10 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "GraphQL tool for Rust projects";
     mainProgram = "graphql-client";
     homepage = "https://github.com/graphql-rust/graphql-client";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ bbigras ];
   };
 })
diff --git a/pkgs/by-name/hc/hck/package.nix b/pkgs/by-name/hc/hck/package.nix
index 0d57a6fcf977..27a5b8d4e20d 100644
--- a/pkgs/by-name/hc/hck/package.nix
+++ b/pkgs/by-name/hc/hck/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Close to drop in replacement for cut that can use a regex delimiter instead of a fixed string";
     homepage = "https://github.com/sstadick/hck";
     changelog = "https://github.com/sstadick/hck/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        unlicense
+      ];
     maintainers = with lib.maintainers; [
       gepbird
     ];
diff --git a/pkgs/by-name/hi/hidapi/package.nix b/pkgs/by-name/hi/hidapi/package.nix
index ae773ba85eac..fb694f53d0da 100644
--- a/pkgs/by-name/hi/hidapi/package.nix
+++ b/pkgs/by-name/hi/hidapi/package.nix
@@ -39,10 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/libusb/hidapi";
     maintainers = with lib.maintainers; [ prusnak ];
     # You can choose between GPLv3, BSD or HIDAPI license (even more liberal)
-    license = with lib.licenses; [
-      bsd3 # or
-      gpl3Only
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        bsd3
+        gpl3Only
+      ];
     pkgConfigModules =
       lib.optionals stdenv.hostPlatform.isDarwin [
         "hidapi"
diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index bd786080ff28..fb04fbbb3382 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -984,10 +984,12 @@ rec {
     meta = {
       description = "Hunspell dictionary for Dutch (Netherlands) from OpenTaal";
       homepage = "https://www.opentaal.org/";
-      license = with lib.licenses; [
-        bsd3 # or
-        cc-by-30
-      ];
+      license =
+        with lib.licenses;
+        OR [
+          bsd3
+          cc-by-30
+        ];
       maintainers = with lib.maintainers; [ artturin ];
     };
   };
diff --git a/pkgs/by-name/hy/hyperfine/package.nix b/pkgs/by-name/hy/hyperfine/package.nix
index b128cc74feb4..7a9a705fd2c7 100644
--- a/pkgs/by-name/hy/hyperfine/package.nix
+++ b/pkgs/by-name/hy/hyperfine/package.nix
@@ -41,10 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line benchmarking tool";
     homepage = "https://github.com/sharkdp/hyperfine";
     changelog = "https://github.com/sharkdp/hyperfine/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       mdaniels5757
       thoughtpolice
diff --git a/pkgs/by-name/im/imagineer/package.nix b/pkgs/by-name/im/imagineer/package.nix
index 3114786491e2..8d4046ebd371 100644
--- a/pkgs/by-name/im/imagineer/package.nix
+++ b/pkgs/by-name/im/imagineer/package.nix
@@ -45,10 +45,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Accessible image processing and conversion from the terminal";
     homepage = "https://github.com/foresterre/sic";
     changelog = "https://github.com/foresterre/sic/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "ig";
   };
diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index aa110337c81b..e54dd9484a7b 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -89,12 +89,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "jumpy";
     homepage = "https://fishfolk.org/games/jumpy";
     changelog = "https://github.com/fishfolk/jumpy/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-      # Assets
-      cc-by-nc-40
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        # Assets
+        cc-by-nc-40
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/la/lalrpop/package.nix b/pkgs/by-name/la/lalrpop/package.nix
index d95c30bfb6c1..caaa4e916f65 100644
--- a/pkgs/by-name/la/lalrpop/package.nix
+++ b/pkgs/by-name/la/lalrpop/package.nix
@@ -37,10 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "LR(1) parser generator for Rust";
     homepage = "https://github.com/lalrpop/lalrpop";
     changelog = "https://github.com/lalrpop/lalrpop/blob/${finalAttrs.src.rev}/RELEASES.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "lalrpop";
     maintainers = with lib.maintainers; [ chayleaf ];
   };
diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
index 868b896a1e6e..994f65d7ff38 100644
--- a/pkgs/by-name/ld/ldproxy/package.nix
+++ b/pkgs/by-name/ld/ldproxy/package.nix
@@ -27,10 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Linker Proxy: a simple tool to forward linker arguments to the actual linker executable";
     homepage = "https://github.com/esp-rs/embuild";
     changelog = "https://github.com/esp-rs/embuild/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ vpochapuis ];
   };
 })
diff --git a/pkgs/by-name/li/libbpf/package.nix b/pkgs/by-name/li/libbpf/package.nix
index 6e6d4756f8b4..0300c3398ef3 100644
--- a/pkgs/by-name/li/libbpf/package.nix
+++ b/pkgs/by-name/li/libbpf/package.nix
@@ -60,10 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library for loading eBPF programs and reading and manipulating eBPF objects from user-space";
     homepage = "https://github.com/libbpf/libbpf";
-    license = with lib.licenses; [
-      lgpl21 # or
-      bsd2
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        lgpl21
+        bsd2
+      ];
     maintainers = with lib.maintainers; [
       thoughtpolice
       vcunat
diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 139b51582094..8f75cd2ecba2 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -97,11 +97,12 @@ stdenv.mkDerivation rec {
       function and PAM module that can be used instead of pam_cracklib. The
       module supports all the options of pam_cracklib.
     '';
-    license = with lib.licenses; [
-      bsd3
-      # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        bsd3
+        gpl2Plus
+      ];
     maintainers = with lib.maintainers; [ jk ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/ls/lscolors/package.nix b/pkgs/by-name/ls/lscolors/package.nix
index 652d2a242fc3..e55bd924c2b9 100644
--- a/pkgs/by-name/ls/lscolors/package.nix
+++ b/pkgs/by-name/ls/lscolors/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust library and tool to colorize paths using LS_COLORS";
     homepage = "https://github.com/sharkdp/lscolors";
     changelog = "https://github.com/sharkdp/lscolors/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
     mainProgram = "lscolors";
   };
diff --git a/pkgs/by-name/ma/mandown/package.nix b/pkgs/by-name/ma/mandown/package.nix
index 5b9208d83e25..d73214dec193 100644
--- a/pkgs/by-name/ma/mandown/package.nix
+++ b/pkgs/by-name/ma/mandown/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Markdown to groff (man page) converter";
     homepage = "https://gitlab.com/kornelski/mandown";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.da157 ];
     mainProgram = "mandown";
   };
diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index 1626ae989e7b..3e2dad381de2 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -140,10 +140,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Blazing fast and lightweight PostGIS vector tiles server";
     homepage = "https://martin.maplibre.org/";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     teams = [ lib.teams.geospatial ];
     sourceProvenance = with lib.sourceTypes; [
       binaryNativeCode # maplibre-native
diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index fbd70069d9b1..b695fcd6d037 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -62,10 +62,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/PyO3/maturin";
     changelog = "https://github.com/PyO3/maturin/blob/v${finalAttrs.version}/Changelog.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       getchoo
       miniharinn
diff --git a/pkgs/by-name/mb/mbedtls/generic.nix b/pkgs/by-name/mb/mbedtls/generic.nix
index 8204cd73e95f..a991521f0c66 100644
--- a/pkgs/by-name/mb/mbedtls/generic.nix
+++ b/pkgs/by-name/mb/mbedtls/generic.nix
@@ -103,8 +103,8 @@ stdenv.mkDerivation rec {
     homepage = "https://www.trustedfirmware.org/projects/mbed-tls/";
     changelog = "https://github.com/Mbed-TLS/mbedtls/blob/${pname}-${version}/ChangeLog";
     description = "Portable cryptographic and TLS library, formerly known as PolarSSL";
-    license = [
-      lib.licenses.asl20 # or
+    license = lib.licenses.OR [
+      lib.licenses.asl20
       lib.licenses.gpl2Plus
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
index 3c8a6f448efe..2a4fd6ac2045 100644
--- a/pkgs/by-name/md/mdbook-pandoc/package.nix
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -38,11 +38,12 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/max-heller/mdbook-pandoc";
     description = "A mdbook backend powered by Pandoc";
     changelog = "https://github.com/max-heller/mdbook-pandoc/releases/tag/${src.tag}";
-    license = with lib.licenses; [
-      asl20
-      # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       astro
     ];
diff --git a/pkgs/by-name/mh/mhost/package.nix b/pkgs/by-name/mh/mhost/package.nix
index cf2e9e383537..0dbfb2f7ef22 100644
--- a/pkgs/by-name/mh/mhost/package.nix
+++ b/pkgs/by-name/mh/mhost/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Modern take on the classic host DNS lookup utility including an easy to use and very fast Rust lookup library";
     homepage = "https://github.com/lukaspustina/mhost";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.mgttlinger ];
     mainProgram = "mhost";
   };
diff --git a/pkgs/by-name/mi/millet/package.nix b/pkgs/by-name/mi/millet/package.nix
index 448a184ecb7c..d8a62ea8c049 100644
--- a/pkgs/by-name/mi/millet/package.nix
+++ b/pkgs/by-name/mi/millet/package.nix
@@ -35,8 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Language server for Standard ML";
     homepage = "https://github.com/azdavis/millet";
     changelog = "https://github.com/azdavis/millet/blob/v${finalAttrs.version}/docs/CHANGELOG.md";
-    license = [
-      lib.licenses.mit # or
+    license = lib.licenses.OR [
+      lib.licenses.mit
       lib.licenses.asl20
     ];
     maintainers = [ ];
diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
index e9286564b474..b333dd2250bc 100644
--- a/pkgs/by-name/mi/miniaudio/package.nix
+++ b/pkgs/by-name/mi/miniaudio/package.nix
@@ -70,10 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Single header audio playback and capture library written in C";
     homepage = "https://github.com/mackron/miniaudio";
     changelog = "https://github.com/mackron/miniaudio/blob/${finalAttrs.version}/CHANGES.md";
-    license = with lib.licenses; [
-      unlicense # or
-      mit0
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        unlicense
+        mit0
+      ];
     maintainers = [ lib.maintainers.jansol ];
     pkgConfigModules = [ "miniaudio" ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ni/nixtract/package.nix b/pkgs/by-name/ni/nixtract/package.nix
index e3d0263f3c8a..0284a59f8552 100644
--- a/pkgs/by-name/ni/nixtract/package.nix
+++ b/pkgs/by-name/ni/nixtract/package.nix
@@ -49,10 +49,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "CLI tool to extract the graph of derivations from a Nix flake";
     homepage = "https://github.com/tweag/nixtract";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     mainProgram = "nixtract";
     maintainers = with lib.maintainers; [ aleksana ];
   };
diff --git a/pkgs/by-name/no/nomino/package.nix b/pkgs/by-name/no/nomino/package.nix
index b75d0f0545f6..716a0c13d11a 100644
--- a/pkgs/by-name/no/nomino/package.nix
+++ b/pkgs/by-name/no/nomino/package.nix
@@ -28,10 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Batch rename utility for developers";
     homepage = "https://github.com/yaa110/nomino";
     changelog = "https://github.com/yaa110/nomino/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "nomino";
   };
diff --git a/pkgs/by-name/ns/nsh/package.nix b/pkgs/by-name/ns/nsh/package.nix
index 23e5be39e998..7bb13dda03a0 100644
--- a/pkgs/by-name/ns/nsh/package.nix
+++ b/pkgs/by-name/ns/nsh/package.nix
@@ -24,8 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nsh";
     homepage = "https://github.com/nuta/nsh";
     changelog = "https://github.com/nuta/nsh/raw/v${finalAttrs.version}/docs/changelog.md";
-    license = [
-      lib.licenses.cc0 # or
+    license = lib.licenses.OR [
+      lib.licenses.cc0
       lib.licenses.mit
     ];
     maintainers = with lib.maintainers; [ cafkafk ];
diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index 9c49e4b37a17..0833b95b9ea5 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -90,10 +90,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Full-featured implementation of the Network Time Protocol";
     homepage = "https://tweedegolf.nl/en/pendulum";
     changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       fpletz
       getchoo
diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 57062466c08b..b669427b60ac 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -116,10 +116,12 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     description = "Command Line Interface for Oracle Cloud Infrastructure";
     homepage = "https://docs.cloud.oracle.com/iaas/Content/API/Concepts/cliconcepts.htm";
     changelog = "https://github.com/oracle/oci-cli/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      upl
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        upl
+      ];
     mainProgram = "oci";
     maintainers = with lib.maintainers; [
       ilian
diff --git a/pkgs/by-name/pa/panamax/package.nix b/pkgs/by-name/pa/panamax/package.nix
index eb2d4b6d1f89..eae03184a344 100644
--- a/pkgs/by-name/pa/panamax/package.nix
+++ b/pkgs/by-name/pa/panamax/package.nix
@@ -31,10 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Mirror rustup and crates.io repositories for offline Rust and cargo usage";
     mainProgram = "panamax";
     homepage = "https://github.com/panamax-rs/panamax";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pa/pandoc-katex/package.nix b/pkgs/by-name/pa/pandoc-katex/package.nix
index 18f50e190c12..59379a1db6c6 100644
--- a/pkgs/by-name/pa/pandoc-katex/package.nix
+++ b/pkgs/by-name/pa/pandoc-katex/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Pandoc filter to render math equations using KaTeX";
     homepage = "https://github.com/xu-cheng/pandoc-katex";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       euxane
     ];
diff --git a/pkgs/by-name/pa/pastel/package.nix b/pkgs/by-name/pa/pastel/package.nix
index f8f46199e1b6..3df68c66983b 100644
--- a/pkgs/by-name/pa/pastel/package.nix
+++ b/pkgs/by-name/pa/pastel/package.nix
@@ -34,10 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line tool to generate, analyze, convert and manipulate colors";
     homepage = "https://github.com/sharkdp/pastel";
     changelog = "https://github.com/sharkdp/pastel/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     mainProgram = "pastel";
   };
diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
index b6416dc81d52..39326377a568 100644
--- a/pkgs/by-name/pi/pike/package.nix
+++ b/pkgs/by-name/pi/pike/package.nix
@@ -105,13 +105,13 @@ let
         powerful built-in data types allowing simple and really fast data manipulation.
       '';
       homepage = "https://pike.lysator.liu.se/";
-      license = with lib.licenses; [
-        gpl2Only
-        # or
-        lgpl2Plus
-        # or
-        mpl20
-      ];
+      license =
+        with lib.licenses;
+        OR [
+          gpl2Only
+          lgpl2Plus
+          mpl20
+        ];
       maintainers = with lib.maintainers; [ siraben ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "pike";
@@ -200,13 +200,13 @@ stdenv.mkDerivation (finalAttrs: {
       powerful built-in data types allowing simple and really fast data manipulation.
     '';
     homepage = "https://pike.lysator.liu.se/";
-    license = with lib.licenses; [
-      gpl2Only
-      # or
-      lgpl2Plus
-      # or
-      mpl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Only
+        lgpl2Plus
+        mpl20
+      ];
     maintainers = with lib.maintainers; [ siraben ];
     # Bootstrap binary is only available for x86_64-linux
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/po/pomsky/package.nix b/pkgs/by-name/po/pomsky/package.nix
index ba55025ba4a5..d20f221b2ff4 100644
--- a/pkgs/by-name/po/pomsky/package.nix
+++ b/pkgs/by-name/po/pomsky/package.nix
@@ -50,10 +50,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "pomsky";
     homepage = "https://pomsky-lang.org";
     changelog = "https://github.com/pomsky-lang/pomsky/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/pq/pqrs/package.nix b/pkgs/by-name/pq/pqrs/package.nix
index 94d58ec90634..3097446eeaa1 100644
--- a/pkgs/by-name/pq/pqrs/package.nix
+++ b/pkgs/by-name/pq/pqrs/package.nix
@@ -27,10 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "CLI tool to inspect Parquet files";
     mainProgram = "pqrs";
     homepage = "https://github.com/manojkarthick/pqrs";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.manojkarthick ];
   };
 })
diff --git a/pkgs/by-name/pr/precious/package.nix b/pkgs/by-name/pr/precious/package.nix
index 69d49aaa6f95..3503acf53e11 100644
--- a/pkgs/by-name/pr/precious/package.nix
+++ b/pkgs/by-name/pr/precious/package.nix
@@ -30,9 +30,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/houseabsolute/precious/releases/tag/v${finalAttrs.version}";
     mainProgram = "precious";
     maintainers = with lib.maintainers; [ abhisheksingh0x558 ];
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
   };
 })
diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
index 4667f5c0fc13..7b7890455cbd 100644
--- a/pkgs/by-name/pr/probe-rs-tools/package.nix
+++ b/pkgs/by-name/pr/probe-rs-tools/package.nix
@@ -85,10 +85,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "CLI tool for on-chip debugging and flashing of ARM chips";
     homepage = "https://probe.rs/";
     changelog = "https://github.com/probe-rs/probe-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       xgroleau
       newam
diff --git a/pkgs/by-name/pr/proximity-sort/package.nix b/pkgs/by-name/pr/proximity-sort/package.nix
index 7bde90941dd1..9ea62a000d03 100644
--- a/pkgs/by-name/pr/proximity-sort/package.nix
+++ b/pkgs/by-name/pr/proximity-sort/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Simple command-line utility for sorting inputs by proximity to a path argument";
     homepage = "https://github.com/jonhoo/proximity-sort";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
     mainProgram = "proximity-sort";
   };
diff --git a/pkgs/by-name/ps/psw/package.nix b/pkgs/by-name/ps/psw/package.nix
index b50d9f880c87..a3283ee3a72b 100644
--- a/pkgs/by-name/ps/psw/package.nix
+++ b/pkgs/by-name/ps/psw/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Command line tool to write random bytes to stdout";
     homepage = "https://github.com/Wulfsta/psw";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ wulfsta ];
   };
 })
diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 39ed15db17da..8b3aeb330a73 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -70,11 +70,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "CSVs sliced, diced & analyzed";
     homepage = "https://github.com/dathere/qsv";
     changelog = "https://github.com/dathere/qsv/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      # or
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        unlicense
+      ];
     inherit mainProgram;
     maintainers = with lib.maintainers; [
       detroyejr
diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index 3e57ffa770ad..0bca0b62642d 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -68,10 +68,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Radicle terminal user interface";
     homepage = "https://radicle.network/nodes/seed.radicle.dev/rad:z39mP9rQAaGmERfUMPULfPUi473tY";
     changelog = "https://radicle.network/nodes/seed.radicle.dev/rad:z39mP9rQAaGmERfUMPULfPUi473tY/tree/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     teams = [ lib.teams.radicle ];
     mainProgram = "rad-tui";
   };
diff --git a/pkgs/by-name/ra/ravedude/package.nix b/pkgs/by-name/ra/ravedude/package.nix
index 202de58d4938..163c9f1db92a 100644
--- a/pkgs/by-name/ra/ravedude/package.nix
+++ b/pkgs/by-name/ra/ravedude/package.nix
@@ -45,10 +45,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Tool to easily flash code onto an AVR microcontroller with avrdude";
     homepage = "https://crates.io/crates/ravedude";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       rvarago
diff --git a/pkgs/by-name/re/reddsaver/package.nix b/pkgs/by-name/re/reddsaver/package.nix
index e37100aafe6d..7624169ec4d5 100644
--- a/pkgs/by-name/re/reddsaver/package.nix
+++ b/pkgs/by-name/re/reddsaver/package.nix
@@ -25,10 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "CLI tool to download saved media from Reddit";
     homepage = "https://github.com/manojkarthick/reddsaver";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.manojkarthick ];
     mainProgram = "reddsaver";
   };
diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index d152f24c5aad..ff52235edb58 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -36,10 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/brevity1swos/rgx";
     description = "Terminal regex tester with real-time matching and multi-engine support";
     changelog = "https://github.com/brevity1swos/rgx/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       Cameo007
       kybe236
diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
index 73d4134f7a6d..d28164c8937e 100644
--- a/pkgs/by-name/rh/rhino/package.nix
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -40,10 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     homepage = "https://rhino.github.io/";
 
-    license = with lib.licenses; [
-      mpl11 # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mpl11
+        gpl2Plus
+      ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index a6e1e9748658..3f006d2bc400 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -66,10 +66,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Utility that combines the usability of The Silver Searcher with the raw speed of grep";
     homepage = "https://github.com/BurntSushi/ripgrep";
     changelog = "https://github.com/BurntSushi/ripgrep/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      unlicense # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        unlicense
+        mit
+      ];
     maintainers = with lib.maintainers; [
       globin
       ma27
diff --git a/pkgs/by-name/ro/roogle/package.nix b/pkgs/by-name/ro/roogle/package.nix
index d2e963c72d60..413e4349d339 100644
--- a/pkgs/by-name/ro/roogle/package.nix
+++ b/pkgs/by-name/ro/roogle/package.nix
@@ -21,10 +21,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust API search engine which allows you to search functions by names and type signatures";
     mainProgram = "roogle";
     homepage = "https://github.com/hkmatsumoto/roogle";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.matthiasbeyer ];
   };
 })
diff --git a/pkgs/by-name/ro/rosenpass/package.nix b/pkgs/by-name/ro/rosenpass/package.nix
index 5555f1be6378..e28ac65c23a7 100644
--- a/pkgs/by-name/ro/rosenpass/package.nix
+++ b/pkgs/by-name/ro/rosenpass/package.nix
@@ -50,10 +50,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Build post-quantum-secure VPNs with WireGuard";
     homepage = "https://rosenpass.eu/";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ wucke13 ];
     teams = with lib.teams; [ ngi ];
     platforms = [
diff --git a/pkgs/by-name/rs/rsass/package.nix b/pkgs/by-name/rs/rsass/package.nix
index 315c697f1585..1e3a09ff3df0 100644
--- a/pkgs/by-name/rs/rsass/package.nix
+++ b/pkgs/by-name/rs/rsass/package.nix
@@ -21,10 +21,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rsass";
     homepage = "https://github.com/kaj/rsass";
     changelog = "https://github.com/kaj/rsass/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ru/rust-audit-info/package.nix b/pkgs/by-name/ru/rust-audit-info/package.nix
index a073e50ad78e..065fd91b8706 100644
--- a/pkgs/by-name/ru/rust-audit-info/package.nix
+++ b/pkgs/by-name/ru/rust-audit-info/package.nix
@@ -23,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line tool to extract the dependency trees embedded in binaries by cargo-auditable";
     mainProgram = "rust-audit-info";
     homepage = "https://github.com/rust-secure-code/cargo-auditable/tree/master/rust-audit-info";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 6a15e9ec0ae6..3d61f1c774a0 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -32,10 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rust-script";
     homepage = "https://rust-script.org";
     changelog = "https://github.com/fornwall/rust-script/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index 4f953720e1fd..93f852c6e012 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -61,10 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/LekKit/RVVM";
     description = "RISC-V Virtual Machine";
-    license = with lib.licenses; [
-      gpl3 # or
-      mpl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl3
+        mpl20
+      ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ kamillaova ];
     mainProgram = "rvvm";
diff --git a/pkgs/by-name/se/sea-orm-cli/package.nix b/pkgs/by-name/se/sea-orm-cli/package.nix
index 5d0c2848b7ca..0b89f8ef6520 100644
--- a/pkgs/by-name/se/sea-orm-cli/package.nix
+++ b/pkgs/by-name/se/sea-orm-cli/package.nix
@@ -37,10 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://www.sea-ql.org/SeaORM";
     description = "Command line utility for SeaORM";
     changelog = "https://github.com/SeaQL/sea-orm/releases/tag/sea-orm-cli%40${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       traxys
       anish
diff --git a/pkgs/by-name/sf/sfz/package.nix b/pkgs/by-name/sf/sfz/package.nix
index ebb1c22421c3..f6425b7aa6a1 100644
--- a/pkgs/by-name/sf/sfz/package.nix
+++ b/pkgs/by-name/sf/sfz/package.nix
@@ -23,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Simple static file serving command-line tool written in Rust";
     homepage = "https://github.com/weihanglo/sfz";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     mainProgram = "sfz";
   };
diff --git a/pkgs/by-name/si/silicon/package.nix b/pkgs/by-name/si/silicon/package.nix
index 033496557f3f..0ae701d61a10 100644
--- a/pkgs/by-name/si/silicon/package.nix
+++ b/pkgs/by-name/si/silicon/package.nix
@@ -60,10 +60,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Create beautiful image of your source code";
     homepage = "https://github.com/Aloxaf/silicon";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       evanjs
       _0x4A6F
diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index 72cbf58c8be7..5ad8a0a6459a 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -99,10 +99,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cross-platform application to monitor your network traffic with ease";
     homepage = "https://github.com/gyulyvgc/sniffnet";
     changelog = "https://github.com/gyulyvgc/sniffnet/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
     teams = [ lib.teams.ngi ];
     mainProgram = "sniffnet";
diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index c6324e24b2bb..cdc5e9d01d5a 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Command line program to generate a graph showing number of GitHub stars of a user, org or repo over time";
     homepage = "https://github.com/dtolnay/star-history";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.matthiasbeyer ];
     mainProgram = "star-history";
   };
diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index d52f72599e58..312168c8ed01 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -49,10 +49,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "A cross-platform, high-performance and asynchronous web server for static files-serving";
     homepage = "https://static-web-server.net/";
     changelog = "https://github.com/static-web-server/static-web-server/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       misilelab
       progrm_jarvis
diff --git a/pkgs/by-name/st/steam-acf/package.nix b/pkgs/by-name/st/steam-acf/package.nix
index 69a9aacce922..79f9074f03ab 100644
--- a/pkgs/by-name/st/steam-acf/package.nix
+++ b/pkgs/by-name/st/steam-acf/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Tool to convert Steam .acf files to JSON";
     homepage = "https://github.com/chisui/acf";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ chisui ];
     mainProgram = "acf";
   };
diff --git a/pkgs/by-name/su/suckit/package.nix b/pkgs/by-name/su/suckit/package.nix
index 2852dcb464b1..38c7f2842bc6 100644
--- a/pkgs/by-name/su/suckit/package.nix
+++ b/pkgs/by-name/su/suckit/package.nix
@@ -32,10 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Recursively visit and download a website's content to your disk";
     homepage = "https://github.com/skallwar/suckit";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     mainProgram = "suckit";
   };
diff --git a/pkgs/by-name/sv/svdtools/package.nix b/pkgs/by-name/sv/svdtools/package.nix
index 1e5f2d55b8e1..5e64840e2b2a 100644
--- a/pkgs/by-name/sv/svdtools/package.nix
+++ b/pkgs/by-name/sv/svdtools/package.nix
@@ -20,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "svdtools";
     homepage = "https://github.com/stm32-rs/svdtools";
     changelog = "https://github.com/stm32-rs/svdtools/blob/v${finalAttrs.version}/CHANGELOG-rust.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ newam ];
   };
 })
diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
index e8fa0aeae4ce..300709ee27a5 100644
--- a/pkgs/by-name/ta/tahoe-lafs/package.nix
+++ b/pkgs/by-name/ta/tahoe-lafs/package.nix
@@ -144,8 +144,8 @@ python3Packages.buildPythonApplication rec {
       are unavailable, malfunctioning, or malicious.
     '';
     homepage = "https://tahoe-lafs.org/";
-    license = [
-      lib.licenses.gpl2Plus # or
+    license = lib.licenses.OR [
+      lib.licenses.gpl2Plus
       (lib.licenses.mkLicense {
         shortName = "tgppl10";
         fullName = "Transitive Grace Period Public Licence version 1.0";
diff --git a/pkgs/by-name/te/texture-synthesis/package.nix b/pkgs/by-name/te/texture-synthesis/package.nix
index 184ff05330be..ce8d6fe68869 100644
--- a/pkgs/by-name/te/texture-synthesis/package.nix
+++ b/pkgs/by-name/te/texture-synthesis/package.nix
@@ -31,10 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Example-based texture synthesis written in Rust";
     homepage = "https://github.com/embarkstudios/texture-synthesis";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ ];
     mainProgram = "texture-synthesis";
   };
diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index 71db1364581f..e7df76bb0692 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -41,10 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/XAMPPRocky/tokei";
     changelog = "https://github.com/XAMPPRocky/tokei/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "tokei";
   };
diff --git a/pkgs/by-name/to/toml2nix/package.nix b/pkgs/by-name/to/toml2nix/package.nix
index 441d7f45a4a7..9496fd5b5491 100644
--- a/pkgs/by-name/to/toml2nix/package.nix
+++ b/pkgs/by-name/to/toml2nix/package.nix
@@ -25,10 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tool to convert TOML files to Nix expressions";
     mainProgram = "toml2nix";
     homepage = "https://crates.io/crates/toml2nix";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/tr/trashy/package.nix b/pkgs/by-name/tr/trashy/package.nix
index 11550cb69e0d..154c8f340fd2 100644
--- a/pkgs/by-name/tr/trashy/package.nix
+++ b/pkgs/by-name/tr/trashy/package.nix
@@ -32,10 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Simple, fast, and featureful alternative to rm and trash-cli";
     homepage = "https://github.com/oberblastmeister/trashy";
     changelog = "https://github.com/oberblastmeister/trashy/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ oberblastmeister ];
     mainProgram = "trash";
     # darwin is unsupported due to https://github.com/Byron/trash-rs/issues/8
diff --git a/pkgs/by-name/ty/typeshare/package.nix b/pkgs/by-name/ty/typeshare/package.nix
index 37d341918bb6..2bcb52038126 100644
--- a/pkgs/by-name/ty/typeshare/package.nix
+++ b/pkgs/by-name/ty/typeshare/package.nix
@@ -42,10 +42,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "typeshare";
     homepage = "https://github.com/1password/typeshare";
     changelog = "https://github.com/1password/typeshare/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index aaac3b445311..93301b0a2e84 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -37,10 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "typos";
     homepage = "https://github.com/crate-ci/typos";
     changelog = "https://github.com/crate-ci/typos/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       mgttlinger
       chrjabs
diff --git a/pkgs/by-name/vi/vivid/package.nix b/pkgs/by-name/vi/vivid/package.nix
index 1e9d9d6a93dd..ebf2c113e1b9 100644
--- a/pkgs/by-name/vi/vivid/package.nix
+++ b/pkgs/by-name/vi/vivid/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Generator for LS_COLORS with support for multiple color themes";
     homepage = "https://github.com/sharkdp/vivid";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "vivid";
diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
index 1f39887e491a..fb3c59e1596f 100644
--- a/pkgs/by-name/wa/wasm-pack/package.nix
+++ b/pkgs/by-name/wa/wasm-pack/package.nix
@@ -36,10 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Utility that builds rust-generated WebAssembly package";
     mainProgram = "wasm-pack";
     homepage = "https://github.com/wasm-bindgen/wasm-pack";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       dhkl
       hythera
diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
index 4af50d5a0698..95b865c6f4be 100644
--- a/pkgs/by-name/wi/wild-unwrapped/package.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/package.nix
@@ -60,8 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Very fast linker for Linux";
     homepage = "https://github.com/wild-linker/wild";
     changelog = "https://github.com/wild-linker/wild/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = [
-      lib.licenses.asl20 # or
+    license = lib.licenses.OR [
+      lib.licenses.asl20
       lib.licenses.mit
     ];
     mainProgram = "wild";
diff --git a/pkgs/by-name/wo/worker-build/package.nix b/pkgs/by-name/wo/worker-build/package.nix
index a7830bfa6811..5ff849538bae 100644
--- a/pkgs/by-name/wo/worker-build/package.nix
+++ b/pkgs/by-name/wo/worker-build/package.nix
@@ -28,10 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tool to be used as a custom build command for a Cloudflare Workers `workers-rs` project";
     mainProgram = "worker-build";
     homepage = "https://github.com/cloudflare/workers-rs";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ happysalada ];
   };
 })
diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
index f79ecf4fa0da..2829ae076bd0 100644
--- a/pkgs/development/interpreters/ruby/rubygems/default.nix
+++ b/pkgs/development/interpreters/ruby/rubygems/default.nix
@@ -36,10 +36,12 @@ stdenv.mkDerivation rec {
     description = "Package management framework for Ruby";
     changelog = "https://github.com/rubygems/rubygems/blob/v${version}/CHANGELOG.md";
     homepage = "https://rubygems.org/";
-    license = with lib.licenses; [
-      mit # or
-      ruby
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        ruby
+      ];
     mainProgram = "gem";
     maintainers = with lib.maintainers; [ zimbatm ];
   };
diff --git a/pkgs/development/libraries/libqaccessibilityclient/default.nix b/pkgs/development/libraries/libqaccessibilityclient/default.nix
index e13a6ce1a284..c688f30b1918 100644
--- a/pkgs/development/libraries/libqaccessibilityclient/default.nix
+++ b/pkgs/development/libraries/libqaccessibilityclient/default.nix
@@ -34,10 +34,12 @@ stdenv.mkDerivation rec {
     description = "Accessibility tools helper library, used e.g. by screen readers";
     homepage = "https://github.com/KDE/libqaccessibilityclient";
     maintainers = with lib.maintainers; [ artturin ];
-    license = with lib.licenses; [
-      lgpl3Only # or
-      lgpl21Only
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Only
+        lgpl21Only
+      ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
index 721987cf0648..8849c071ead6 100644
--- a/pkgs/development/libraries/qtfeedback/default.nix
+++ b/pkgs/development/libraries/qtfeedback/default.nix
@@ -45,10 +45,12 @@ mkDerivation {
   meta = {
     description = "Qt Tactile Feedback";
     homepage = "https://github.com/qt/qtfeedback";
-    license = with lib.licenses; [
-      lgpl3Only # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Only
+        gpl2Plus
+      ];
     maintainers = with lib.maintainers; [
       dotlambda
       OPNA2608
diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
index 325032dac931..207d2b374bc1 100644
--- a/pkgs/development/python-modules/adblock/default.nix
+++ b/pkgs/development/python-modules/adblock/default.nix
@@ -87,9 +87,11 @@ buildPythonPackage rec {
     homepage = "https://github.com/ArniDagur/python-adblock/";
     changelog = "https://github.com/ArniDagur/python-adblock/blob/${version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ dotlambda ];
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
   };
 }
diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 6ee54dff36af..6c4f61c44ccf 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -97,10 +97,12 @@ buildPythonPackage rec {
     description = "Asynchronous SSHv2 Python client and server library";
     homepage = "https://asyncssh.readthedocs.io/";
     changelog = "https://github.com/ronf/asyncssh/blob/v${version}/docs/changes.rst";
-    license = with lib.licenses; [
-      epl20 # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        epl20
+        gpl2Plus
+      ];
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bibtexparser/default.nix b/pkgs/development/python-modules/bibtexparser/default.nix
index 2bd046db87e7..9fb1748da118 100644
--- a/pkgs/development/python-modules/bibtexparser/default.nix
+++ b/pkgs/development/python-modules/bibtexparser/default.nix
@@ -37,9 +37,11 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Bibtex parser for Python";
     homepage = "https://github.com/sciunto-org/python-bibtexparser";
-    license = with lib.licenses; [
-      lgpl3Only # or
-      bsd3
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Only
+        bsd3
+      ];
   };
 })
diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 9c2055246739..38e019d39aa1 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -46,10 +46,12 @@ buildPythonPackage (finalAttrs: {
     description = "Tooling for devicetree validation using YAML and jsonschema";
     homepage = "https://github.com/devicetree-org/dt-schema/";
     changelog = "https://github.com/devicetree-org/dt-schema/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      bsd2 # or
-      gpl2Only
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        bsd2
+        gpl2Only
+      ];
     maintainers = with lib.maintainers; [ sorki ];
 
     # Library not loaded: @rpath/libfdt.1.dylib
diff --git a/pkgs/development/python-modules/gemfileparser2/default.nix b/pkgs/development/python-modules/gemfileparser2/default.nix
index 0060337278c2..3930d4975a28 100644
--- a/pkgs/development/python-modules/gemfileparser2/default.nix
+++ b/pkgs/development/python-modules/gemfileparser2/default.nix
@@ -32,10 +32,12 @@ buildPythonPackage rec {
     description = "Library to parse Rubygem gemspec and Gemfile files";
     homepage = "https://github.com/aboutcode-org/gemfileparser2";
     changelog = "https://github.com/aboutcode-org/gemfileparser2/blob/v${version}/CHANGELOG.rst";
-    license = with lib.licenses; [
-      mit # or
-      gpl3Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        gpl3Plus
+      ];
     maintainers = with lib.maintainers; [ harvidsen ];
   };
 }
diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index b7ea7afee759..d86ca6cec3b3 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -44,10 +44,12 @@ buildPythonPackage rec {
     description = "Quickly rewrite git repository history";
     homepage = "https://github.com/newren/git-filter-repo";
     changelog = "https://github.com/newren/git-filter-repo/releases/tag/v${version}";
-    license = with lib.licenses; [
-      mit # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        gpl2Plus
+      ];
     maintainers = with lib.maintainers; [
       aiotter
       fab
diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 9b06a7f458b0..66833243bfe9 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -48,10 +48,12 @@ buildPythonPackage rec {
     description = "Oracle Cloud Infrastructure Python SDK";
     homepage = "https://github.com/oracle/oci-python-sdk";
     changelog = "https://github.com/oracle/oci-python-sdk/blob/${src.tag}/CHANGELOG.rst";
-    license = with lib.licenses; [
-      asl20 # or
-      upl
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        upl
+      ];
     maintainers = with lib.maintainers; [
       ilian
     ];
diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
index 780dea4780a2..97f9d6a4500e 100644
--- a/pkgs/development/python-modules/oracledb/default.nix
+++ b/pkgs/development/python-modules/oracledb/default.nix
@@ -40,10 +40,12 @@ buildPythonPackage (finalAttrs: {
     description = "Python driver for Oracle Database";
     homepage = "https://oracle.github.io/python-oracledb";
     changelog = "https://github.com/oracle/python-oracledb/blob/${finalAttrs.src.tag}/doc/src/release_notes.rst";
-    license = with lib.licenses; [
-      asl20 # and or
-      upl
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        upl
+      ];
     maintainers = with lib.maintainers; [ harvidsen ];
   };
 })
diff --git a/pkgs/development/python-modules/pyexiftool/default.nix b/pkgs/development/python-modules/pyexiftool/default.nix
index e8604a11229f..7119fee26039 100644
--- a/pkgs/development/python-modules/pyexiftool/default.nix
+++ b/pkgs/development/python-modules/pyexiftool/default.nix
@@ -35,10 +35,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/sylikc/pyexiftool/blob/${src.rev}/CHANGELOG.md";
     description = "Python wrapper for exiftool";
     homepage = "https://github.com/sylikc/pyexiftool";
-    license = with lib.licenses; [
-      bsd3 # or
-      gpl3Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        bsd3
+        gpl3Plus
+      ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index fbeaa7e823e9..75b8c8e9b016 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -120,10 +120,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/pypdfium2-team/pypdfium2/releases/tag/${version}";
     description = "Python bindings to PDFium";
     homepage = "https://pypdfium2.readthedocs.io/";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ booxter ];
   };
 }
diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
index 605f1e9fdc32..e4202a3c8fbe 100644
--- a/pkgs/development/python-modules/pyroute2/default.nix
+++ b/pkgs/development/python-modules/pyroute2/default.nix
@@ -44,10 +44,12 @@ buildPythonPackage (finalAttrs: {
     description = "Python Netlink library";
     homepage = "https://github.com/svinota/pyroute2";
     changelog = "https://github.com/svinota/pyroute2/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
-    license = with lib.licenses; [
-      asl20 # or
-      gpl2Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        gpl2Plus
+      ];
     maintainers = with lib.maintainers; [
       fab
       mic92
diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 0880c7c69e57..9a2e35bcab71 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -86,10 +86,12 @@ buildPythonPackage (finalAttrs: {
     description = "Python bindings for ØMQ";
     homepage = "https://pyzmq.readthedocs.io/";
     changelog = "https://pyzmq.readthedocs.io/en/latest/changelog.html";
-    license = with lib.licenses; [
-      bsd3 # or
-      lgpl3Only
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        bsd3
+        lgpl3Only
+      ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/simsimd/default.nix b/pkgs/development/python-modules/simsimd/default.nix
index 9e79da1e329b..e92a23cf098c 100644
--- a/pkgs/development/python-modules/simsimd/default.nix
+++ b/pkgs/development/python-modules/simsimd/default.nix
@@ -44,11 +44,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/${src.tag}";
     description = "Portable mixed-precision BLAS-like vector math library for x86 and ARM";
     homepage = "https://github.com/ashvardanian/SimSIMD";
-    license = with lib.licenses; [
-      asl20
-      # or
-      bsd3
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        bsd3
+      ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
index 9aa659952bc5..e4dbdb0b8ad1 100644
--- a/pkgs/development/python-modules/testresources/default.nix
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -35,10 +35,12 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Pyunit extension for managing expensive test resources";
     homepage = "https://launchpad.net/testresources";
-    license = with lib.licenses; [
-      asl20 # or
-      bsd3
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        bsd3
+      ];
     maintainers = with lib.maintainers; [ nickcao ];
   };
 })
diff --git a/pkgs/development/python-modules/trio-asyncio/default.nix b/pkgs/development/python-modules/trio-asyncio/default.nix
index 434ca8a5552f..4b0e121e9d93 100644
--- a/pkgs/development/python-modules/trio-asyncio/default.nix
+++ b/pkgs/development/python-modules/trio-asyncio/default.nix
@@ -65,10 +65,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/python-trio/trio-asyncio/blob/v${version}/docs/source/history.rst";
     description = "Re-implementation of the asyncio mainloop on top of Trio";
     homepage = "https://github.com/python-trio/trio-asyncio";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/development/python-modules/unasync/default.nix b/pkgs/development/python-modules/unasync/default.nix
index c6e111913a83..bca5bacdc31e 100644
--- a/pkgs/development/python-modules/unasync/default.nix
+++ b/pkgs/development/python-modules/unasync/default.nix
@@ -42,10 +42,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/python-trio/unasync/releases/tag/v${version}";
     description = "Project that can transform your asynchronous code into synchronous code";
     homepage = "https://github.com/python-trio/unasync";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index cb9c9c520e79..86ac76a10c9d 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -159,10 +159,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust toolchain installer";
     homepage = "https://www.rustup.rs/";
     changelog = "https://github.com/rust-lang/rustup/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       mic92
     ];
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fbaac092998a..ed03f94596f2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25179,10 +25179,12 @@ with self;
     meta = {
       description = "Perl bindings to the msgpack C library";
       homepage = "https://github.com/jacquesg/p5-MsgPack-Raw";
-      license = with lib.licenses; [
-        gpl1Plus # or
-        artistic1
-      ];
+      license =
+        with lib.licenses;
+        OR [
+          gpl1Plus
+          artistic1
+        ];
       maintainers = [ ];
     };
   };
@@ -25339,10 +25341,12 @@ with self;
     meta = {
       description = "Perl bindings for Neovim";
       homepage = "https://github.com/jacquesg/p5-Neovim-Ext";
-      license = with lib.licenses; [
-        gpl1Plus # or
-        artistic1
-      ];
+      license =
+        with lib.licenses;
+        OR [
+          gpl1Plus
+          artistic1
+        ];
       maintainers = [ ];
     };
   };
