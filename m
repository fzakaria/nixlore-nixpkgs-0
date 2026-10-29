From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Thu, 29 Oct 2026 19:28:59 +0000
Message-ID: <580644.patch.d0473373247a@nixpkgs.nixlore.dev>
In-Reply-To: <580644@nixpkgs.nixlore.dev>
References: <580644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580644/commits/d0473373247adb8b79462550ee34c3c341342ddc
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect

continuation of: #548250
---
 pkgs/by-name/_2/_2ship2harkinian/package.nix           |  4 ++--
 pkgs/by-name/au/aube/package.nix                       |  6 +++---
 pkgs/by-name/au/autodock-vina/package.nix              |  4 ++--
 pkgs/by-name/au/autopen/package.nix                    |  4 ++--
 pkgs/by-name/ba/bazel-buildtools/package.nix           |  6 +++---
 pkgs/by-name/be/bend/package.nix                       |  2 +-
 pkgs/by-name/bi/biblioteca/package.nix                 |  2 +-
 pkgs/by-name/bo/boat-cli/package.nix                   |  6 +++---
 pkgs/by-name/bp/bpfilter/package.nix                   |  4 ++--
 pkgs/by-name/bu/budget-tracker-tui/package.nix         |  6 +++---
 pkgs/by-name/ca/cambia/package.nix                     |  8 ++++----
 pkgs/by-name/cg/cgt-calc/package.nix                   |  8 ++++----
 pkgs/by-name/ch/chainsaw/package.nix                   |  6 +++---
 pkgs/by-name/ch/chiaki-ng/package.nix                  |  2 +-
 pkgs/by-name/cl/clash-rs/package.nix                   |  4 ++--
 pkgs/by-name/co/coc-toml/package.nix                   |  4 ++--
 pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix  |  6 +++---
 pkgs/by-name/co/cosmic-ext-calculator/package.nix      |  6 +++---
 pkgs/by-name/co/cosmic-ext-tweaks/package.nix          |  6 +++---
 pkgs/by-name/cu/cuda-oxide/package.nix                 |  8 ++++----
 pkgs/by-name/cv/cvehound/package.nix                   |  8 ++++----
 pkgs/by-name/ds/dsda-launcher/package.nix              |  4 ++--
 pkgs/by-name/fb/fb303/package.nix                      |  4 ++--
 pkgs/by-name/fb/fbthrift/package.nix                   | 10 +++++-----
 pkgs/by-name/fl/flow/package.nix                       |  4 ++--
 pkgs/by-name/fo/folly/package.nix                      | 10 +++++-----
 pkgs/by-name/fp/fpp/package.nix                        |  2 +-
 pkgs/by-name/fr/freedv/package.nix                     |  2 +-
 pkgs/by-name/fv/fvm/package.nix                        |  4 ++--
 pkgs/by-name/gh/gh-review-conductor/package.nix        |  6 +++---
 pkgs/by-name/gi/git-pr/package.nix                     |  2 +-
 pkgs/by-name/gm/gmap/package.nix                       |  6 +++---
 pkgs/by-name/go/goldboot/package.nix                   |  6 +++---
 pkgs/by-name/ha/hanko/package.nix                      |  6 +++---
 pkgs/by-name/ha/hawkeye/package.nix                    |  4 ++--
 pkgs/by-name/hs/hstr/package.nix                       |  4 ++--
 pkgs/by-name/hy/hysteria/package.nix                   |  4 ++--
 pkgs/by-name/in/infer/package.nix                      |  2 +-
 pkgs/by-name/ka/kanban/package.nix                     |  2 +-
 pkgs/by-name/kr/krillinai/package.nix                  |  6 +++---
 pkgs/by-name/ku/kulala-fmt/package.nix                 |  4 ++--
 pkgs/by-name/ku/kurve/package.nix                      |  6 +++---
 pkgs/by-name/le/leo-lang/package.nix                   |  6 +++---
 pkgs/by-name/li/libcdio/package.nix                    |  2 +-
 pkgs/by-name/li/librechat/package.nix                  |  4 ++--
 pkgs/by-name/mn/mnxdom/package.nix                     |  4 ++--
 pkgs/by-name/mv/mvfst/package.nix                      |  4 ++--
 pkgs/by-name/na/naja/package.nix                       |  6 +++---
 pkgs/by-name/ni/nix-your-shell/package.nix             |  6 +++---
 pkgs/by-name/no/novelwriter/package.nix                |  4 ++--
 pkgs/by-name/op/opensplat/package.nix                  |  6 +++---
 pkgs/by-name/pq/pqcscan/package.nix                    |  6 +++---
 pkgs/by-name/pr/prisma_6/package.nix                   |  2 +-
 pkgs/by-name/pr/prisma_7/package.nix                   |  2 +-
 pkgs/by-name/pr/procdump/package.nix                   |  4 ++--
 pkgs/by-name/ps/pshs/package.nix                       |  2 +-
 pkgs/by-name/py/pyrefly/package.nix                    |  4 ++--
 pkgs/by-name/py/pyrra/package.nix                      |  6 +++---
 pkgs/by-name/rc/rclone-ui/package.nix                  |  8 ++++----
 pkgs/by-name/re/revive/package.nix                     |  4 ++--
 pkgs/by-name/rk/rke/package.nix                        |  6 +++---
 pkgs/by-name/ro/rocksdb/package.nix                    |  4 ++--
 pkgs/by-name/sa/sable-unwrapped/package.nix            |  6 +++---
 pkgs/by-name/sa/sandbox-runtime/package.nix            |  6 +++---
 pkgs/by-name/sa/sapling/package.nix                    |  2 +-
 pkgs/by-name/sn/snarkos/package.nix                    |  2 +-
 pkgs/by-name/su/super/package.nix                      |  6 +++---
 pkgs/by-name/ta/tasks/package.nix                      |  6 +++---
 pkgs/by-name/tc/tcping-rs/package.nix                  |  6 +++---
 pkgs/by-name/tr/transmission-rss/package.nix           |  4 ++--
 pkgs/by-name/tr/trealla/package.nix                    |  4 ++--
 pkgs/by-name/tr/trigger-control/package.nix            |  4 ++--
 pkgs/by-name/uc/ucode/package.nix                      | 10 +++++-----
 pkgs/by-name/vi/vimcats/package.nix                    |  6 +++---
 pkgs/by-name/wa/wangle/package.nix                     |  4 ++--
 pkgs/by-name/wa/watchman/package.nix                   |  6 +++---
 pkgs/by-name/wd/wdt/package.nix                        |  6 +++---
 pkgs/by-name/wf/wfa2-lib/package.nix                   |  4 ++--
 pkgs/by-name/wi/winboat/package.nix                    |  6 +++---
 pkgs/by-name/wl/wl-screenrec/package.nix               |  4 ++--
 pkgs/by-name/wo/workset/package.nix                    |  4 ++--
 pkgs/by-name/wp/wprecon/package.nix                    |  6 +++---
 .../datamodel-code-generator/default.nix               |  6 +++---
 pkgs/development/python-modules/dbt-core/default.nix   |  6 +++---
 pkgs/development/python-modules/usort/default.nix      |  6 +++---
 pkgs/top-level/all-packages.nix                        | 10 +++++-----
 86 files changed, 214 insertions(+), 214 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index bcef2bedde09..2668e8fc1247 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "5.0.1";
 
   src = fetchFromGitHub {
-    owner = "HarbourMasters";
+    owner = "2ship2harkinian";
     repo = "2ship2harkinian";
     tag = finalAttrs.version;
     hash = "sha256-+8c6AolEjM7VDhlNTnMRoQMLze4DssARlHl33nJ1zM8=";
@@ -298,7 +298,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/HarbourMasters/2ship2harkinian";
+    homepage = "https://github.com/2ship2harkinian/2ship2harkinian";
     description = "PC port of Majora's Mask with modern controls, widescreen, high-resolution, and more";
     mainProgram = "2s2h";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
index 7345589893ff..26379169406e 100644
--- a/pkgs/by-name/au/aube/package.nix
+++ b/pkgs/by-name/au/aube/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.32.0";
 
   src = fetchFromGitHub {
-    owner = "jdx";
+    owner = "aubepkg";
     repo = "aube";
     tag = "v${finalAttrs.version}";
     hash = "sha256-0BnaxRk6+KY4AGZ31lis0zxc9uWp3OrxCgp9SgOrqNI=";
@@ -56,8 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Fast Node.js package manager";
-    homepage = "https://github.com/jdx/aube";
-    changelog = "https://github.com/jdx/aube/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/aubepkg/aube";
+    changelog = "https://github.com/aubepkg/aube/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       chillcicada
diff --git a/pkgs/by-name/au/autodock-vina/package.nix b/pkgs/by-name/au/autodock-vina/package.nix
index fa0fdf149786..243352544fd9 100644
--- a/pkgs/by-name/au/autodock-vina/package.nix
+++ b/pkgs/by-name/au/autodock-vina/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "ccsb-scripps";
+    owner = "forlilab";
     repo = "autodock-vina";
     tag = "v${finalAttrs.version}";
     hash = "sha256-AQJl/EUAkdIQJZSN27sbjG7dYbQxeEb8Pd+p2kKRnvA=";
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "One of the fastest and most widely used open-source docking engines";
     homepage = "https://vina.scripps.edu/";
-    changelog = "https://github.com/ccsb-scripps/AutoDock-Vina/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/forlilab/AutoDock-Vina/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ natsukium ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/au/autopen/package.nix b/pkgs/by-name/au/autopen/package.nix
index e8a88b80396b..4b17ca37724d 100644
--- a/pkgs/by-name/au/autopen/package.nix
+++ b/pkgs/by-name/au/autopen/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "emilazy";
-    repo = "autopen";
+    repo = "boot-security-tools";
     tag = "v${finalAttrs.version}";
     hash = "sha256-7/uAwpNNQByKAjrpr6R40dkVWg5t15bqLD4KJNT53wI=";
   };
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Cryptographic signing tool with an object‐capability interface";
-    homepage = "https://github.com/emilazy/autopen";
+    homepage = "https://github.com/emilazy/boot-security-tools";
     license = lib.licenses.blueOak100;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     teams = [ lib.teams.boot-security ];
diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index 12a11a18c839..26198f616894 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "10.1.0";
 
   src = fetchFromGitHub {
-    owner = "bazelbuild";
+    owner = "bazel-contrib";
     repo = "buildtools";
     rev = "v${finalAttrs.version}";
     hash = "sha256-6yWPmjKyZsYZZ73a+yryZl1xAREiPFiBANnZZJ4Qv5o=";
@@ -36,8 +36,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Tools for working with Google's bazel buildtool. Includes buildifier, buildozer, and unused_deps";
-    homepage = "https://github.com/bazelbuild/buildtools";
-    changelog = "https://github.com/bazelbuild/buildtools/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/bazel-contrib/buildtools";
+    changelog = "https://github.com/bazel-contrib/buildtools/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.bazel ];
   };
diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
index d8342d72993c..cc94a6c79f58 100644
--- a/pkgs/by-name/be/bend/package.nix
+++ b/pkgs/by-name/be/bend/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.2.37";
 
   src = fetchFromGitHub {
-    owner = "HigherOrderCO";
+    owner = "bendlang";
     repo = "Bend";
     tag = finalAttrs.version;
     hash = "sha256-8uBEI9GKUETk8t6Oanb0OECe3MlJ486QnccOuhIxPuY=";
diff --git a/pkgs/by-name/bi/biblioteca/package.nix b/pkgs/by-name/bi/biblioteca/package.nix
index 5979b4a68ed7..f569e75b24e9 100644
--- a/pkgs/by-name/bi/biblioteca/package.nix
+++ b/pkgs/by-name/bi/biblioteca/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.8";
 
   src = fetchFromGitHub {
-    owner = "workbenchdev";
+    owner = "sonnyp";
     repo = "Biblioteca";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
diff --git a/pkgs/by-name/bo/boat-cli/package.nix b/pkgs/by-name/bo/boat-cli/package.nix
index dc5ae77aac79..4444b79a9a9e 100644
--- a/pkgs/by-name/bo/boat-cli/package.nix
+++ b/pkgs/by-name/bo/boat-cli/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "coko7";
-    repo = "boat-cli";
+    repo = "boat";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6VrjJYrP/EDK0e303lJT045Ox4Kebn9yr4dbrd8V3F8=";
   };
@@ -34,8 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Basic Opinionated Activity Tracker, a command line interface inspired by bartib.";
-    homepage = "https://github.com/coko7/boat-cli";
-    changelog = "https://github.com/coko7/boat-cli/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/coko7/boat";
+    changelog = "https://github.com/coko7/boat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ tgi74 ];
     mainProgram = "boat";
diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
index 6f360c557dfa..2d9d18f7be47 100644
--- a/pkgs/by-name/bp/bpfilter/package.nix
+++ b/pkgs/by-name/bp/bpfilter/package.nix
@@ -23,7 +23,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   version = "0.7.0";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "bpfilter";
     tag = "v${finalAttrs.version}";
     hash = "sha256-7WEPyfaB7WRlSrlgqbt/T/2H62mN+o/5Fm80Z0C0ztk=";
@@ -74,7 +74,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "BPF-based packet filtering framework";
     homepage = "https://bpfilter.io";
-    changelog = "https://github.com/facebook/bpfilter/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/meta/bpfilter/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.jmbaur ];
     mainProgram = "bpfilter";
diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
index 6a470230bab0..e9331e2d3bab 100644
--- a/pkgs/by-name/bu/budget-tracker-tui/package.nix
+++ b/pkgs/by-name/bu/budget-tracker-tui/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Feromond";
-    repo = "budget_tracker_tui";
+    repo = "budget-tracker-tui";
     tag = "v${finalAttrs.version}";
     hash = "sha256-WflCwLK4GI0UOzpJGnZBpNd1EDoxn/+wTgNz4HXfbaY=";
   };
@@ -21,9 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/Feromond/budget_tracker_tui";
+    homepage = "https://github.com/Feromond/budget-tracker-tui";
     description = "Terminal User Interface (TUI) budget tracker";
-    changelog = "https://github.com/Feromond/budget_tracker_tui/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/Feromond/budget-tracker-tui/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "Budget_Tracker";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ tomasrivera ];
diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index efce5768170f..f7538b71f292 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -14,7 +14,7 @@ let
   version = "0.2.1";
 
   src = fetchFromGitHub {
-    owner = "arg274";
+    owner = "rokkhonorg";
     repo = "cambia";
     rev = "bef0975f72e15b925d881ab70d3bc556ecf4ff7f";
     hash = "sha256-4/GKvU3r4JpOKgkLgSOKEHnSoIsjgjQU6pay2deiIng=";
@@ -22,7 +22,7 @@ let
 
   meta = {
     description = "Compact disc ripper log checking utility";
-    homepage = "https://github.com/arg274/cambia";
+    homepage = "https://github.com/rokkhonorg/cambia";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
@@ -58,10 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-dNgFQiJrakdP0ynyVcak6cKU02Z5dcw2nhh9XhlWsOg=";
 
   cargoPatches = [
-    # https://github.com/arg274/cambia/pull/5
+    # https://github.com/rokkhonorg/cambia/pull/5
     (fetchpatch {
       name = "cargo.lock.patch";
-      url = "https://github.com/arg274/cambia/commit/b47944fbaf4e631ede25c560a4d7e684a2ad5014.patch";
+      url = "https://github.com/rokkhonorg/cambia/commit/b47944fbaf4e631ede25c560a4d7e684a2ad5014.patch";
       hash = "sha256-y9WkEmzBaFJ0eHWK0hVmB6+IdWespp79N9lSuteZZAI=";
     })
   ];
diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 482be86743b2..12dcbfb85240 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -12,7 +12,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "KapJI";
+    owner = "cgt-calc";
     repo = "capital-gains-calculator";
     tag = "v${finalAttrs.version}";
     hash = "sha256-KPzADW+n82X08IMfSIl5JyYPm8fxbbowud8sBdUxRgA=";
@@ -20,9 +20,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patches = [
     (fetchpatch {
-      # https://github.com/KapJI/capital-gains-calculator/pull/781
+      # https://github.com/cgt-calc/capital-gains-calculator/pull/781
       name = "update uv-build requirement.patch";
-      url = "https://github.com/KapJI/capital-gains-calculator/commit/0222eafdcf1911f3e2fd781697dc53311f529f62.patch";
+      url = "https://github.com/cgt-calc/capital-gains-calculator/commit/0222eafdcf1911f3e2fd781697dc53311f529f62.patch";
       hash = "sha256-L8jgrdA9t3x8mdaLmAuW6vFhHCLGA+0gQ/8j9EcYKhE=";
     })
   ];
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "UK capital gains tax calculator";
-    homepage = "https://github.com/KapJI/capital-gains-calculator";
+    homepage = "https://github.com/cgt-calc/capital-gains-calculator";
     license = lib.licenses.mit;
     mainProgram = "cgt-calc";
     maintainers = with lib.maintainers; [ ambroisie ];
diff --git a/pkgs/by-name/ch/chainsaw/package.nix b/pkgs/by-name/ch/chainsaw/package.nix
index 4f67ba9e1e4b..8a3e7b2ce08d 100644
--- a/pkgs/by-name/ch/chainsaw/package.nix
+++ b/pkgs/by-name/ch/chainsaw/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "2.17.1";
 
   src = fetchFromGitHub {
-    owner = "WithSecureLabs";
+    owner = "WithSecureOpenSource";
     repo = "chainsaw";
     tag = "v${finalAttrs.version}";
     hash = "sha256-bS6xYFfbnD8ZgSzVt+CQWGhfQCFYfzj1pRjLVlk8QMg=";
@@ -36,8 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Rapidly Search and Hunt through Windows Forensic Artefacts";
-    homepage = "https://github.com/WithSecureLabs/chainsaw";
-    changelog = "https://github.com/WithSecureLabs/chainsaw/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/WithSecureOpenSource/chainsaw";
+    changelog = "https://github.com/WithSecureOpenSource/chainsaw/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "chainsaw";
diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index 9055a91ae94c..b9a0fe2e3110 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.10.0";
 
   src = fetchFromGitHub {
-    owner = "streetpea";
+    owner = "chiaki-ng";
     repo = "chiaki-ng";
     tag = "v${finalAttrs.version}";
     hash = "sha256-se60wu1rwk/w5QG+pFvdtKD+zsJQdOmBole2WY2KCxw=";
diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 77bbccc44043..d7e1cf5d2365 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.10.10";
 
   src = fetchFromGitHub {
-    owner = "Watfaq";
+    owner = "Watfaq-legacy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-RmxAi+0tgCAubwUTWv9w77yBdeIoEvYVxxyeHAe4Nbo=";
@@ -79,7 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Custom protocol, rule based network proxy software";
-    homepage = "https://github.com/Watfaq/clash-rs";
+    homepage = "https://github.com/Watfaq-legacy/clash-rs";
     mainProgram = "clash";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
diff --git a/pkgs/by-name/co/coc-toml/package.nix b/pkgs/by-name/co/coc-toml/package.nix
index e7f1532ff673..28af333a56d8 100644
--- a/pkgs/by-name/co/coc-toml/package.nix
+++ b/pkgs/by-name/co/coc-toml/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.2.5";
 
   src = fetchFromGitHub {
-    owner = "kkiyama117";
+    owner = "neoclide";
     repo = "coc-toml";
     tag = "v${finalAttrs.version}";
     hash = "sha256-iyQRa4h23mfmCmujNYYV8Y+82+HLYUtXgBzU1dtovYc=";
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Toml extension for coc.nvim";
-    homepage = "https://github.com/kkiyama117/coc-toml";
+    homepage = "https://github.com/neoclide/coc-toml";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ soopyc ];
   };
diff --git a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
index 14bc7565794f..7d6c0412758a 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
-    repo = "minimon-applet";
+    repo = "cosmic-ext-applet-minimon";
     tag = "v${finalAttrs.version}";
     hash = "sha256-0ZLyjcn+h/IUXEMbTvbyKI7Qt5YRNBxUXV/7OHRsHLU=";
   };
@@ -42,9 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/minimon-applet/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon/releases/tag/v${finalAttrs.version}";
     description = "COSMIC applet for displaying CPU/Memory/Network/Disk/GPU usage in the Panel or Dock";
-    homepage = "https://github.com/cosmic-utils/minimon-applet";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-minimon";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
index c4d50d553ba6..1f542e903a8f 100644
--- a/pkgs/by-name/co/cosmic-ext-calculator/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
-    repo = "calculator";
+    repo = "cosmic-ext-calculator";
     tag = finalAttrs.version;
     hash = "sha256-t8xuM0B2eh2AbAhDgSOGapTwmmm9eC+wHsqwq4Jn5yU=";
   };
@@ -52,9 +52,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/calculator/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-utils/cosmic-ext-calculator/releases/tag/${finalAttrs.version}";
     description = "Calculator for the COSMIC Desktop Environment";
-    homepage = "https://github.com/cosmic-utils/calculator";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-calculator";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-calculator";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
index 053aabe84074..9252a6b60566 100644
--- a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
-    repo = "tweaks";
+    repo = "cosmic-ext-tweaks";
     tag = finalAttrs.version;
     hash = "sha256-kREYDT42Xh/APrZAs3uho6Mw2MNEGeG0jc00I2yQemI=";
   };
@@ -52,9 +52,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/tweaks/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-utils/cosmic-ext-tweaks/releases/tag/${finalAttrs.version}";
     description = "Tweaking tool for the COSMIC Desktop Environment";
-    homepage = "https://github.com/cosmic-utils/tweaks";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-tweaks";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-tweaks";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/cu/cuda-oxide/package.nix b/pkgs/by-name/cu/cuda-oxide/package.nix
index 136b049a8d31..1332a1fc4a51 100644
--- a/pkgs/by-name/cu/cuda-oxide/package.nix
+++ b/pkgs/by-name/cu/cuda-oxide/package.nix
@@ -14,8 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "NVlabs";
-    repo = "cuda-oxide";
+    owner = "NVIDIA";
+    repo = "cuda-rust";
     tag = "v${finalAttrs.version}";
     hash = "sha256-dOa/ScWgEQre0f9MgxFVLRtuNcqr2JC61XP7FsHAP2A=";
   };
@@ -51,8 +51,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Experimental Rust-to-CUDA compiler that lets you write (SIMT) GPU kernels in safe(ish), idiomatic Rust";
-    homepage = "https://github.com/NVlabs/cuda-oxide";
-    changelog = "https://github.com/NVlabs/cuda-oxide/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/NVIDIA/cuda-rust";
+    changelog = "https://github.com/NVIDIA/cuda-rust/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
diff --git a/pkgs/by-name/cv/cvehound/package.nix b/pkgs/by-name/cv/cvehound/package.nix
index ef7c9402a587..61e738464a3a 100644
--- a/pkgs/by-name/cv/cvehound/package.nix
+++ b/pkgs/by-name/cv/cvehound/package.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "evdenis";
+    owner = "linux-analysis";
     repo = "cvehound";
     tag = finalAttrs.version;
     hash = "sha256-UvjmlAm/8B4KfE9grvvgn37Rui+ZRfs2oTLqYYgqcUQ=";
@@ -54,9 +54,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Tool to check linux kernel source dump for known CVEs";
-    homepage = "https://github.com/evdenis/cvehound";
-    changelog = "https://github.com/evdenis/cvehound/blob/${finalAttrs.src.rev}/ChangeLog";
-    # See https://github.com/evdenis/cvehound/issues/22
+    homepage = "https://github.com/linux-analysis/cvehound";
+    changelog = "https://github.com/linux-analysis/cvehound/blob/${finalAttrs.src.rev}/ChangeLog";
+    # See https://github.com/linux-analysis/cvehound/issues/22
     license = with lib.licenses; [
       gpl2Only
       gpl3Plus
diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
index 1f02682de9fe..9e02adf9c43c 100644
--- a/pkgs/by-name/ds/dsda-launcher/package.nix
+++ b/pkgs/by-name/ds/dsda-launcher/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.5.2";
 
   src = fetchFromGitHub {
-    owner = "Pedro-Beirao";
+    owner = "dsda-org";
     repo = "dsda-launcher";
     tag = "v${finalAttrs.version}";
     hash = "sha256-lk4MtITvJKh6p3x8KhJl3Yqs4VJjSr2aJTIaGmyABpQ=";
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/Pedro-Beirao/dsda-launcher";
+    homepage = "https://github.com/dsda-org/dsda-launcher";
     description = "Launcher GUI for the dsda-doom source port";
     mainProgram = "dsda-launcher";
     license = lib.licenses.gpl3;
diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 4d390d8fee6b..b2d48525b393 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "fb303";
     tag = "v${finalAttrs.version}";
     hash = "sha256-euqoTxNizn4cA9UY/U6X6m2bV1owEuqEQIDEiDM9n5w=";
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Base Thrift service and a common set of functionality for querying stats, options, and other information from a service";
-    homepage = "https://github.com/facebook/fb303";
+    homepage = "https://github.com/meta/fb303";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 141c170c5ef2..5a214785bbe5 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "fbthrift";
     tag = "v${finalAttrs.version}";
     hash = "sha256-bzi4DRGOQy8HXLQa6roMY3CRqteoJxz2Xo6SsLfOdhY=";
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     # "/build/source/build/thrift/lib/thrift/gen-cpp2/any_rep_types.h:12:10:
     # fatal error: thrift/lib/thrift/gen-cpp2/type_types.h: No such file or
     # directory"
-    # https://github.com/facebook/fbthrift/pull/709
+    # https://github.com/meta/fbthrift/pull/709
     ./thriftmetadata-dependency-type-cpp2-target.patch
   ];
 
@@ -106,8 +106,8 @@ stdenv.mkDerivation (finalAttrs: {
   #
   # See:
   #
-  # * <https://github.com/facebook/fbthrift/issues/618>
-  # * <https://github.com/facebook/fbthrift/issues/607>
+  # * <https://github.com/meta/fbthrift/issues/618>
+  # * <https://github.com/meta/fbthrift/issues/607>
   # * <https://github.com/Homebrew/homebrew-core/blob/2135255c78d026541a4106fa98580795740db694/Formula/f/fbthrift.rb#L52-L55>
   #
   # I don’t know why we didn’t need this before the bump to 202
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Facebook's branch of Apache Thrift";
     mainProgram = "thrift1";
-    homepage = "https://github.com/facebook/fbthrift";
+    homepage = "https://github.com/meta/fbthrift";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
index fe9bd6dcc814..5738b85ffc91 100644
--- a/pkgs/by-name/fl/flow/package.nix
+++ b/pkgs/by-name/fl/flow/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.318.0";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "flow";
     tag = "v${finalAttrs.version}";
     hash = "sha256-FlrQzfFYGDydlYR7AgC+sXBGQtMhDzazV1C5OxVbuuY=";
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Static type checker for JavaScript";
     mainProgram = "flow";
     homepage = "https://flow.org/";
-    changelog = "https://github.com/facebook/flow/blob/${finalAttrs.src.tag}/Changelog.md";
+    changelog = "https://github.com/meta/flow/blob/${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.mit;
     platforms = ocamlPackages.ocaml.meta.platforms;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 58d4e35319f7..55ca7bc65588 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "folly";
     tag = "v${finalAttrs.version}";
     hash = "sha256-xxS1FU3thl8UA1DzumVEazelISayLioabFjKlXX67Yk=";
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  # https://github.com/facebook/folly/blob/main/folly/DiscriminatedPtr.h
+  # https://github.com/meta/folly/blob/main/folly/DiscriminatedPtr.h
   # error: #error "DiscriminatedPtr is x64, arm64, ppc64 and riscv64 specific code."
   doCheck =
     stdenv.hostPlatform.isx86_64
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     # `dev` output’s CMake files.
     ./install-test-certs.patch
 
-    # https://github.com/facebook/folly/pull/2561
+    # https://github.com/meta/folly/pull/2561
     ./memset-memcpy-aarch64.patch
 
     # https://github.com/Homebrew/homebrew-core/blob/1bebfe2c3e393a65c27f3e74f254770219b126f3/Formula/f/folly.rb#L83
@@ -212,9 +212,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open-source C++ library developed and used at Facebook";
-    homepage = "https://github.com/facebook/folly";
+    homepage = "https://github.com/meta/folly";
     license = lib.licenses.asl20;
-    # 32bit is not supported: https://github.com/facebook/folly/issues/103
+    # 32bit is not supported: https://github.com/meta/folly/issues/103
     platforms = lib.platforms.unix;
     badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/fp/fpp/package.nix b/pkgs/by-name/fp/fpp/package.nix
index 5c5b645db904..2ca613c8943a 100644
--- a/pkgs/by-name/fp/fpp/package.nix
+++ b/pkgs/by-name/fp/fpp/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.9.5";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "PathPicker";
     rev = finalAttrs.version;
     sha256 = "sha256-4BkdGvG/RyF3JBnd/X5r5nboEHG4aqahcYHDunMv2zU=";
diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index df3c685e9c2b..dbc229c4024e 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.4.0";
 
   src = fetchFromGitHub {
-    owner = "drowe67";
+    owner = "freedv";
     repo = "freedv-gui";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Nd0oOGiMrERviaGOtdOQ0KTSSL/+69Q2bRHjojBUknU=";
diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 28cf5b6ab2e0..8a75dbe5aaef 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -13,7 +13,7 @@ buildDartApplication (finalAttrs: {
   version = "4.3.1";
 
   src = fetchFromGitHub {
-    owner = "conceptadev";
+    owner = "btwld";
     repo = "fvm";
     tag = finalAttrs.version;
     hash = "sha256-6NQbcPb8J/xUG289c/51Ck4Ms/ceXq50V0bbWq4iAeU=";
@@ -44,7 +44,7 @@ buildDartApplication (finalAttrs: {
 
   meta = {
     description = "Simple CLI to manage Flutter SDK versions";
-    homepage = "https://github.com/conceptadev/fvm";
+    homepage = "https://github.com/btwld/fvm";
     license = lib.licenses.mit;
     mainProgram = "fvm";
     maintainers = [ ];
diff --git a/pkgs/by-name/gh/gh-review-conductor/package.nix b/pkgs/by-name/gh/gh-review-conductor/package.nix
index e2ac288d3d91..ed59dc017cdd 100644
--- a/pkgs/by-name/gh/gh-review-conductor/package.nix
+++ b/pkgs/by-name/gh/gh-review-conductor/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "gh-tui-tools";
-    repo = "gh-review-conductor";
+    repo = "gh-review-responder";
     tag = "v${finalAttrs.version}";
     hash = "sha256-B6wjZoBGltfb/qsApzoPPFG1w1f7AyuCAvQVSVtkX4M=";
   };
@@ -33,8 +33,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "GitHub CLI extension to apply PR review comments and suggestions directly to your local code";
-    homepage = "https://github.com/gh-tui-tools/gh-review-conductor";
-    changelog = "https://github.com/gh-tui-tools/gh-review-conductor/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/gh-tui-tools/gh-review-responder";
+    changelog = "https://github.com/gh-tui-tools/gh-review-responder/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       vdemeester
diff --git a/pkgs/by-name/gi/git-pr/package.nix b/pkgs/by-name/gi/git-pr/package.nix
index 2c436e0da673..11c8a3d8ff4b 100644
--- a/pkgs/by-name/gi/git-pr/package.nix
+++ b/pkgs/by-name/gi/git-pr/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "picosh";
-    repo = "git-pr";
+    repo = "patchbin";
     tag = "v${finalAttrs.version}";
     hash = "sha256-2A2rP7yr8faVoIYAWprr+t7MwDPerhsuOjWWEl1mhXw=";
   };
diff --git a/pkgs/by-name/gm/gmap/package.nix b/pkgs/by-name/gm/gmap/package.nix
index ed28769a2a63..d4e872d0b2f0 100644
--- a/pkgs/by-name/gm/gmap/package.nix
+++ b/pkgs/by-name/gm/gmap/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.4.0";
 
   src = fetchFromGitHub {
-    owner = "marawny";
+    owner = "pimarawan";
     repo = "gmap";
     tag = "v${finalAttrs.version}";
     hash = "sha256-bHQjOZrY7tuyI7ScX+Hazkch4QtPD7bxc3+fy+HCVVs=";
@@ -41,8 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Built for developers who live in the CLI and want quick,
       powerful insights.
     '';
-    homepage = "https://github.com/marawny/gmap";
-    changelog = "https://github.com/marawny/gmap/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/pimarawan/gmap";
+    changelog = "https://github.com/pimarawan/gmap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "gmap";
diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
index 99ed4f4a7fb3..89a7e81ece51 100644
--- a/pkgs/by-name/go/goldboot/package.nix
+++ b/pkgs/by-name/go/goldboot/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.0.10";
 
   src = fetchFromGitHub {
-    owner = "fossable";
+    owner = "cilki";
     repo = "goldboot";
     rev = "goldboot-v${finalAttrs.version}";
     hash = "sha256-O9yhyJZpjQxC0HP43RsOgPMOKp6d23SNhMLiGtmwXzs=";
@@ -47,8 +47,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     mainProgram = "goldboot";
     description = "Immutable infrastructure for the desktop";
-    homepage = "https://github.com/fossable/goldboot";
-    changelog = "https://github.com/fossable/goldboot/releases/tag/goldboot-v${finalAttrs.version}";
+    homepage = "https://github.com/cilki/goldboot";
+    changelog = "https://github.com/cilki/goldboot/releases/tag/goldboot-v${finalAttrs.version}";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cilki ];
diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
index 2e549f103b4e..863544e6f37f 100644
--- a/pkgs/by-name/ha/hanko/package.nix
+++ b/pkgs/by-name/ha/hanko/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.1.3";
 
   src = fetchFromGitHub {
-    owner = "SRv6d";
+    owner = "marvinvogt";
     repo = "hanko";
     tag = "v${finalAttrs.version}";
     hash = "sha256-raQl8inNOO9pRQnlESrQ5dSbQG7uC3LtQIv8AOqD+e0=";
@@ -38,8 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Keeps your Git allowed signers file up to date";
-    homepage = "https://github.com/SRv6d/hanko";
-    changelog = "https://github.com/SRv6d/hanko/blob/main/CHANGELOG.md";
+    homepage = "https://github.com/marvinvogt/hanko";
+    changelog = "https://github.com/marvinvogt/hanko/blob/main/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ srv6d ];
     mainProgram = "hanko";
diff --git a/pkgs/by-name/ha/hawkeye/package.nix b/pkgs/by-name/ha/hawkeye/package.nix
index b7f3927b17b1..88f067e4f623 100644
--- a/pkgs/by-name/ha/hawkeye/package.nix
+++ b/pkgs/by-name/ha/hawkeye/package.nix
@@ -10,7 +10,7 @@ rustPackages.rustPlatform.buildRustPackage (finalAttrs: {
   version = "6.5.1";
 
   src = fetchFromGitHub {
-    owner = "korandoru";
+    owner = "fast";
     repo = "hawkeye";
     tag = "v${finalAttrs.version}";
     hash = "sha256-TBWPpfSr5ONr7HzEzPr3TbQo3fl4Szj/7cl3NafyYms=";
@@ -23,7 +23,7 @@ rustPackages.rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/korandoru/hawkeye";
+    homepage = "https://github.com/fast/hawkeye";
     description = "Simple license header checker and formatter, in multiple distribution forms";
     license = lib.licenses.asl20;
     mainProgram = "hawkeye";
diff --git a/pkgs/by-name/hs/hstr/package.nix b/pkgs/by-name/hs/hstr/package.nix
index b5b40ce6b109..354a90f0afdb 100644
--- a/pkgs/by-name/hs/hstr/package.nix
+++ b/pkgs/by-name/hs/hstr/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.2";
 
   src = fetchFromGitHub {
-    owner = "dvorka-oss";
+    owner = "dvorka";
     repo = "hstr";
     tag = "v${finalAttrs.version}";
     hash = "sha256-c+YUpry96OGJ7nmBw180W2r0z4EBd2Cl3SyOQrNxP+o=";
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--prefix=$(out)" ];
 
   meta = {
-    homepage = "https://github.com/dvorka-oss/hstr";
+    homepage = "https://github.com/dvorka/hstr";
     description = "Shell history suggest box - easily view, navigate, search and use your command history";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.matthiasbeyer ];
diff --git a/pkgs/by-name/hy/hysteria/package.nix b/pkgs/by-name/hy/hysteria/package.nix
index 707682357d93..d4f0ad73437b 100644
--- a/pkgs/by-name/hy/hysteria/package.nix
+++ b/pkgs/by-name/hy/hysteria/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "2.13.0";
 
   src = fetchFromGitHub {
-    owner = "apernet";
+    owner = "HyNetworks";
     repo = "hysteria";
     rev = "app/v${finalAttrs.version}";
     hash = "sha256-58gzUq6qc4h44d2BdQFK9Fv7r6amQFT4xXgJDFDrsps=";
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Feature-packed proxy & relay utility optimized for lossy, unstable connections";
-    homepage = "https://github.com/apernet/hysteria";
+    homepage = "https://github.com/HyNetworks/hysteria";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ oluceps ];
diff --git a/pkgs/by-name/in/infer/package.nix b/pkgs/by-name/in/infer/package.nix
index 6e34ed9016f2..3e5099bede14 100644
--- a/pkgs/by-name/in/infer/package.nix
+++ b/pkgs/by-name/in/infer/package.nix
@@ -42,7 +42,7 @@ let
   pname = "infer";
   version = "1.3.0";
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = pname;
     tag = "v${version}";
     hash = "sha256-Kq7sJVBqe4ei1HbZz8R+P4V6yxisxEmPVHjyVlpL1aw=";
diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 33f4d26ea827..87fc2e70afa3 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.9.0";
 
   src = fetchFromGitHub {
-    owner = "fulsomenko";
+    owner = "kanban-rs";
     repo = "kanban";
     tag = "v${finalAttrs.version}";
     hash = "sha256-g9gpnYLuK7sIJ6HFz5aG9LcsHvb1NLuSRCz4+XwRwIc=";
diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
index a1ab7d851602..4f11a918a433 100644
--- a/pkgs/by-name/kr/krillinai/package.nix
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "krillinai";
-    repo = "KrillinAI";
+    repo = "OpenCreator";
     tag = "v${finalAttrs.version}";
     hash = "sha256-k1p9v3MQklycW2FsDCyEWNwjLFSymxx1qVg5qhC8xgI=";
   };
@@ -51,8 +51,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Video translation and dubbing tool";
-    homepage = "https://github.com/krillinai/KrillinAI";
-    changelog = "https://github.com/krillinai/KrillinAI/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/krillinai/OpenCreator";
+    changelog = "https://github.com/krillinai/OpenCreator/releases/tag/v${finalAttrs.version}";
     mainProgram = "krillinai-desktop";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
index 4570d23a8c73..65ed85bbcc14 100644
--- a/pkgs/by-name/ku/kulala-fmt/package.nix
+++ b/pkgs/by-name/ku/kulala-fmt/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "mistweaverco";
+    owner = "dont-be-evil-company";
     repo = "kulala-fmt";
     tag = "v${finalAttrs.version}";
     hash = "sha256-sARZDtrF8JihVuE2Ix/f4h/OWIbdGW48xpVJlVmTdYY=";
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Opinionated .http and .rest files linter and formatter";
-    homepage = "https://github.com/mistweaverco/kulala-fmt";
+    homepage = "https://github.com/dont-be-evil-company/kulala-fmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ CnTeng ];
     mainProgram = "kulala-fmt";
diff --git a/pkgs/by-name/ku/kurve/package.nix b/pkgs/by-name/ku/kurve/package.nix
index 36af7658bd19..78ee98d9fd40 100644
--- a/pkgs/by-name/ku/kurve/package.nix
+++ b/pkgs/by-name/ku/kurve/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "luisbocanegra";
-    repo = "kurve";
+    repo = "plasma-audio-visualizer";
     tag = "v${finalAttrs.version}";
     hash = "sha256-EEOKf/0Ti/PyhxUs4n56jRvDFBLVwsZx2icO5PzBIrQ=";
   };
@@ -45,8 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "KDE Plasma widget displaying CAVA audio visualizations.";
-    homepage = "https://github.com/luisbocanegra/kurve";
-    changelog = "https://github.com/luisbocanegra/kurve/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/luisbocanegra/plasma-audio-visualizer";
+    changelog = "https://github.com/luisbocanegra/plasma-audio-visualizer/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ chrisheib ];
     inherit (kdePackages.kwindowsystem.meta) platforms;
diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
index a6e900ac47b4..324c8b90807a 100644
--- a/pkgs/by-name/le/leo-lang/package.nix
+++ b/pkgs/by-name/le/leo-lang/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "3.4.0";
 
   src = fetchFromGitHub {
-    owner = "ProvableHQ";
+    owner = "aleo-labs-protocol";
     repo = "leo";
     tag = "v${finalAttrs.version}";
     hash = "sha256-VDhD2devY2GPa2vGbZ0hSg1tIc6WJ5pgyDM6RsSb12U=";
@@ -45,8 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Functional, statically-typed programming language built for writing private applications";
-    homepage = "https://github.com/ProvableHQ/leo";
-    changelog = "https://github.com/ProvableHQ/leo/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/aleo-labs-protocol/leo";
+    changelog = "https://github.com/aleo-labs-protocol/leo/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ anstylian ];
     mainProgram = "leo";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 7cfc813cc26b..ef532bcad4eb 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "libcdio";
-    repo = "libcdio";
+    repo = "libcdio-C";
     tag = finalAttrs.version;
     hash = "sha256-NZj6sMIhBORh2ZBs/WGI4BYri1REog4ovUug1t5p8Y8=";
   };
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index b6a09851ba06..85cdc474f651 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -14,7 +14,7 @@ buildNpmPackage (finalAttrs: {
   version = "0.8.8";
 
   src = fetchFromGitHub {
-    owner = "danny-avila";
+    owner = "LibreChat-AI";
     repo = "LibreChat";
     tag = "v${finalAttrs.version}";
     hash = "sha256-y3qxc7RgxLWBodK8KXSMh4ZI0qjkbj/b+8xutsbuEjs=";
@@ -92,7 +92,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Open-source app for all your AI conversations, fully customizable and compatible with any AI provider";
-    homepage = "https://github.com/danny-avila/LibreChat";
+    homepage = "https://github.com/LibreChat-AI/LibreChat";
     changelog = "https://www.librechat.ai/changelog/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/mn/mnxdom/package.nix b/pkgs/by-name/mn/mnxdom/package.nix
index 664c61ec9745..44932862e3c0 100644
--- a/pkgs/by-name/mn/mnxdom/package.nix
+++ b/pkgs/by-name/mn/mnxdom/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.0";
 
   src = fetchFromGitHub {
-    owner = "rpatters1";
+    owner = "mnx-works";
     repo = "mnxdom";
     tag = "v${finalAttrs.version}";
     hash = "sha256-zM8NRdVKY4RI9fNrVU/BpWOkhmmT9HLrOi21YKPGd0k=";
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "MNX Document Object Model for C++17";
-    homepage = "https://github.com/rpatters1/mnxdom";
+    homepage = "https://github.com/mnx-works/mnxdom";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "mnxdom";
diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index ceea48d8cbba..6bec3533116c 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
     hash = "sha256-H5T039YtYWP01UFtg7Y/7uGt9jhYEa7Q7j/9JhhSDfw=";
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Implementation of the QUIC transport protocol";
-    homepage = "https://github.com/facebook/mvfst";
+    homepage = "https://github.com/meta/mvfst";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 5b089cd6411a..08817a437ed0 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.1";
 
   src = fetchFromGitHub {
-    owner = "najaeda";
+    owner = "keplertech";
     repo = "naja";
     tag = "v${finalAttrs.version}";
     hash = "sha256-QKKV1+xhodA66404ez7w+V0gYatsCoAYq3IuvB3QPnA=";
@@ -109,8 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Structural Netlist API (and more) for EDA post synthesis flow development";
-    homepage = "https://github.com/najaeda/naja";
-    changelog = "https://github.com/najaeda/naja/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/keplertech/naja";
+    changelog = "https://github.com/keplertech/naja/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.ngi ];
     mainProgram = "naja_edit";
diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
index 3dedca30b6e2..75715bb802da 100644
--- a/pkgs/by-name/ni/nix-your-shell/package.nix
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.4.10";
 
   src = fetchFromGitHub {
-    owner = "MercuryTechnologies";
+    owner = "mercury";
     repo = "nix-your-shell";
     tag = "v${finalAttrs.version}";
     hash = "sha256-u94lxsvJrvpKitDDVCoolqHyZMfnQTGtyBwlCegv7Ro=";
@@ -31,8 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     mainProgram = "nix-your-shell";
     description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
-    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
-    changelog = "https://github.com/MercuryTechnologies/nix-your-shell/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/mercury/nix-your-shell";
+    changelog = "https://github.com/mercury/nix-your-shell/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ _9999years ];
   };
diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index b43b071f50f2..bc034c1fa8d6 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vkbo";
+    owner = "saga-soft";
     repo = "novelWriter";
     tag = "v${version}";
     hash = "sha256-WkV1Un3ktrVDANpwmW7PCwOHmVb5aePb7k4QkKAKRRg=";
@@ -57,7 +57,7 @@ python3.pkgs.buildPythonApplication {
   meta = {
     description = "Open source plain text editor designed for writing novels";
     homepage = "https://novelwriter.io";
-    changelog = "https://github.com/vkbo/novelWriter/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/saga-soft/novelWriter/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ pluiedev ];
     mainProgram = "novelwriter";
diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index c69f7ce03478..9af05e0fe70f 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -33,7 +33,7 @@ stdenv'.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "pierotofy";
+    owner = "WebODM";
     repo = "OpenSplat";
     tag = "v${finalAttrs.version}";
     hash = "sha256-u2UmD0O3sUWELYb4CjQE19i4HUjLMcaWqOinQH0PPTM=";
@@ -41,7 +41,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   patches = [
     (fetchpatch2 {
-      url = "https://github.com/pierotofy/OpenSplat/commit/7fb96e86a43ac6cfd3eb3a7f6be190c5f2dbeb73.patch";
+      url = "https://github.com/WebODM/OpenSplat/commit/7fb96e86a43ac6cfd3eb3a7f6be190c5f2dbeb73.patch";
       hash = "sha256-hWJWU/n1pRAAbExAYUap6CoSjIu2dzCToUmacSSpa0I=";
     })
   ];
@@ -142,7 +142,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Production-grade 3D gaussian splatting";
-    homepage = "https://github.com/pierotofy/OpenSplat/";
+    homepage = "https://github.com/WebODM/OpenSplat/";
     license = [
       # main
       lib.licenses.agpl3Only
diff --git a/pkgs/by-name/pq/pqcscan/package.nix b/pkgs/by-name/pq/pqcscan/package.nix
index ed8c754c378b..cb8fef373686 100644
--- a/pkgs/by-name/pq/pqcscan/package.nix
+++ b/pkgs/by-name/pq/pqcscan/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "anvilsecure";
-    repo = "pqcscan";
+    repo = "pqcutils";
     tag = finalAttrs.version;
     hash = "sha256-+IwUESqmxvZu53n5ORNoYVD8JiSwAjD9AudnsXfIKvc=";
   };
@@ -24,8 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Post-Quantum Cryptography Scanner";
-    homepage = "https://github.com/anvilsecure/pqcscan";
-    changelog = "https://github.com/anvilsecure/pqcscan/releases/tag/${finalAttrs.src.rev}";
+    homepage = "https://github.com/anvilsecure/pqcutils";
+    changelog = "https://github.com/anvilsecure/pqcutils/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pqcscan";
diff --git a/pkgs/by-name/pr/prisma_6/package.nix b/pkgs/by-name/pr/prisma_6/package.nix
index e256a87c3af8..891a10d54951 100644
--- a/pkgs/by-name/pr/prisma_6/package.nix
+++ b/pkgs/by-name/pr/prisma_6/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "prisma";
-    repo = "prisma";
+    repo = "orm";
     tag = finalAttrs.version;
     hash = "sha256-1U0eBCnvVj8IVIDgw7n/hAWOZatTjl+nrCJMbhgRSV4=";
   };
diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index bfdbca653c08..bf164b7aca7b 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "prisma";
-    repo = "prisma";
+    repo = "orm";
     tag = finalAttrs.version;
     hash = "sha256-VOKqrTD18XaCDQ2l5AgND4L8r4OJ3JXJvFgQJ+h1xUw=";
   };
diff --git a/pkgs/by-name/pr/procdump/package.nix b/pkgs/by-name/pr/procdump/package.nix
index ca24ebeb987e..383cf71f1d55 100644
--- a/pkgs/by-name/pr/procdump/package.nix
+++ b/pkgs/by-name/pr/procdump/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Microsoft";
-    repo = "ProcDump-for-Linux";
+    repo = "ProcDump-Linux";
     rev = finalAttrs.version;
     sha256 = "sha256-gVswAezHl7E2cBTJEQhPFXhHkzhWVHSpPF8m0s8+ekc=";
   };
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Linux version of the ProcDump Sysinternals tool";
     mainProgram = "procdump";
-    homepage = "https://github.com/Microsoft/ProcDump-for-Linux";
+    homepage = "https://github.com/microsoft/ProcDump-Linux";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index a51d8bf90774..1ea142976c94 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.3";
 
   src = fetchFromGitHub {
-    owner = "projg2";
+    owner = "gentoo";
     repo = "pshs";
     rev = "v${finalAttrs.version}";
     hash = "sha256-sfhhxeQa0rmBerfAemuHou0N001Zq5Hh7s7utxLQHOI=";
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 7df921c2617a..c471ea54c70e 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.3.2";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "pyrefly";
     tag = finalAttrs.version;
     hash = "sha256-Uid4IpymX9+3TtLlLjl1B1nqAczgfgjphe0cuk0neVE=";
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Fast type checker and IDE for Python";
-    homepage = "https://github.com/facebook/pyrefly";
+    homepage = "https://github.com/meta/pyrefly";
     license = lib.licenses.mit;
     mainProgram = "pyrefly";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
index edde56d23ffa..e2a882b0896f 100644
--- a/pkgs/by-name/py/pyrra/package.nix
+++ b/pkgs/by-name/py/pyrra/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   version = "0.10.2";
 
   src = fetchFromGitHub {
-    owner = "pyrra-dev";
+    owner = "prometheus-community";
     repo = "pyrra";
     tag = "v${finalAttrs.version}";
     hash = "sha256-mm37W8IsUzMl8zRElYo6rtAoctBMs2av5uHqVuHH63w=";
@@ -50,8 +50,8 @@ buildGoModule (finalAttrs: {
   meta = {
     mainProgram = "pyrra";
     description = "Making SLOs with Prometheus manageable, accessible, and easy to use for everyone!";
-    homepage = "https://github.com/pyrra-dev/pyrra";
-    changelog = "https://github.com/pyrra-dev/pyrra/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/prometheus-community/pyrra";
+    changelog = "https://github.com/prometheus-community/pyrra/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index a46be88668db..e550b6f35a7b 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "3.7.5";
 
   src = fetchFromGitHub {
-    owner = "rclone-ui";
+    owner = "rclone";
     repo = "rclone-ui";
     tag = "v${finalAttrs.version}";
     hash = "sha256-7rNFJDx1Gsr9EywnRaToOdbZOhL4Yyz6Xpv+0Qhh638=";
@@ -85,9 +85,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Cross-platform desktop GUI for rclone & S3";
-    homepage = "https://github.com/rclone-ui/rclone-ui";
-    downloadPage = "https://github.com/rclone-ui/rclone-ui";
-    changelog = "https://github.com/rclone-ui/rclone-ui/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/rclone/rclone-ui";
+    downloadPage = "https://github.com/rclone/rclone-ui";
+    changelog = "https://github.com/rclone/rclone-ui/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "rclone-ui";
diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 1d52fa9cad00..62352fc751e0 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
   version = "1.17.1";
 
   src = fetchFromGitHub {
-    owner = "mgechev";
+    owner = "revive-lint";
     repo = "revive";
     tag = "v${finalAttrs.version}";
     hash = "sha256-3s12X7DhTSXzipkvBRlpMuAitS+mcx2GiKTd0drYapQ=";
@@ -68,7 +68,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "revive";
     longDescription = "Drop-in replacement for golint. Revive provides a framework for development of custom rules, and lets you define a strict preset for enhancing your development & code review processes";
     homepage = "https://revive.run";
-    downloadPage = "https://github.com/mgechev/revive";
+    downloadPage = "https://github.com/revive-lint/revive";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ andrewfield ];
   };
diff --git a/pkgs/by-name/rk/rke/package.nix b/pkgs/by-name/rk/rke/package.nix
index 97e1becaa972..5a7a4bbc7fb0 100644
--- a/pkgs/by-name/rk/rke/package.nix
+++ b/pkgs/by-name/rk/rke/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "1.8.14";
 
   src = fetchFromGitHub {
-    owner = "rancher";
+    owner = "rancher-archives";
     repo = "rke";
     rev = "v${finalAttrs.version}";
     hash = "sha256-wprIpvNTPu4HD4+FaBZCUpZGdveytLgXOA72loYK+6I=";
@@ -26,10 +26,10 @@ buildGoModule (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/rancher/rke";
+    homepage = "https://github.com/rancher-archives/rke";
     description = "Extremely simple, lightning fast Kubernetes distribution that runs entirely within containers";
     mainProgram = "rke";
-    changelog = "https://github.com/rancher/rke/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/rancher-archives/rke/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 1a762263ab49..8bce61beac51 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "10.10.1";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
     hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://rocksdb.org";
     description = "Library that provides an embeddable, persistent key-value store for fast storage";
-    changelog = "https://github.com/facebook/rocksdb/raw/v${finalAttrs.version}/HISTORY.md";
+    changelog = "https://github.com/meta/rocksdb/raw/v${finalAttrs.version}/HISTORY.md";
     license =
       with lib.licenses;
       OR [
diff --git a/pkgs/by-name/sa/sable-unwrapped/package.nix b/pkgs/by-name/sa/sable-unwrapped/package.nix
index a537a5287a1f..43c054e8cc74 100644
--- a/pkgs/by-name/sa/sable-unwrapped/package.nix
+++ b/pkgs/by-name/sa/sable-unwrapped/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "SableClient";
-    repo = "Sable";
+    repo = "Sable-Legacy";
     tag = "v${finalAttrs.version}";
     hash = "sha256-RwYKaJ4k2lqXjVSPN/o0Qw8GIGnXfb6acCpva36qQoM=";
   };
@@ -69,8 +69,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "An almost stable Matrix client";
-    homepage = "https://github.com/SableClient/Sable";
-    changelog = "https://github.com/SableClient/Sable/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/SableClient/Sable-Legacy";
+    changelog = "https://github.com/SableClient/Sable-Legacy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index 4c1110c30ccb..c96d6df60cab 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "anthropic-experimental";
+    owner = "anthropics";
     repo = "sandbox-runtime";
     tag = "v${finalAttrs.version}";
     hash = "sha256-mnxo49ng4fY0YantniE9xQm2qU37xZLBepNsmKH0wJA=";
@@ -56,8 +56,8 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Lightweight sandboxing tool for enforcing filesystem and network restrictions on arbitrary processes at the OS level, without requiring a container";
-    changelog = "https://github.com/anthropic-experimental/sandbox-runtime/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/anthropic-experimental/sandbox-runtime";
+    changelog = "https://github.com/anthropics/sandbox-runtime/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/anthropics/sandbox-runtime";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "srt";
diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index 26ee322b641d..7772f1c6f28b 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -42,7 +42,7 @@ let
   });
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "sapling";
     tag = version;
     hash = "sha256-NvfSx6BMbwOFY+y6Yb/tyUNYeuL8WCoc+HSVys8Ko0Y=";
diff --git a/pkgs/by-name/sn/snarkos/package.nix b/pkgs/by-name/sn/snarkos/package.nix
index 94a37e8d08a4..05c65f771555 100644
--- a/pkgs/by-name/sn/snarkos/package.nix
+++ b/pkgs/by-name/sn/snarkos/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   version = "2.2.7";
 
   src = fetchFromGitHub {
-    owner = "ProvableHQ";
+    owner = "aleo-labs-protocol";
     repo = "snarkOS";
     rev = "v${version}";
     sha256 = "sha256-+z9dgg5HdR+Gomug03gI1zdCU6t4SBHkl1Pxoq69wrc=";
diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
index 3c312caeba31..0c277f7d2641 100644
--- a/pkgs/by-name/su/super/package.nix
+++ b/pkgs/by-name/su/super/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   version = "0.3.0";
 
   src = fetchFromGitHub {
-    owner = "brimdata";
+    owner = "superdb";
     repo = "super";
     tag = "v${finalAttrs.version}";
     hash = "sha256-T/L5w15gZVTbs0jHTkHPnHwTJ2s+ILfouHyQMEXkq1M=";
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/brimdata/super/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/superdb/super/releases/tag/v${finalAttrs.version}";
     description = "Analytics database that puts JSON and relational tables on equal footing";
     homepage = "https://superdb.org";
     license = lib.licenses.mkLicense {
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
       free = false;
       fullName = "SuperDB Source Available License version 1.0";
       redistributable = true;
-      url = "https://github.com/brimdata/super/blob/5baa422ab9791bfc1a7f778b2e4354885825adf8/LICENSE.md";
+      url = "https://github.com/superdb/super/blob/5baa422ab9791bfc1a7f778b2e4354885825adf8/LICENSE.md";
     };
     mainProgram = "super";
     maintainers = with lib.maintainers; [ hythera ];
diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index fbbcc20bcc3f..4a8206e4ca1e 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
-    repo = "tasks";
+    repo = "cosmic-ext-tasks";
     tag = finalAttrs.version;
     hash = "sha256-gW9e+iYscJgwBdFf7QmYjnydUxrfAuS4VAoVce24eyk=";
   };
@@ -54,9 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/tasks/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-utils/cosmic-ext-tasks/releases/tag/${finalAttrs.version}";
     description = "Simple task management application for the COSMIC desktop";
-    homepage = "https://github.com/cosmic-utils/tasks";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-tasks";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       GaetanLepage
diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
index b79a89097843..2429974e7b83 100644
--- a/pkgs/by-name/tc/tcping-rs/package.nix
+++ b/pkgs/by-name/tc/tcping-rs/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.2.27";
 
   src = fetchFromGitHub {
-    owner = "lvillis";
+    owner = "oksyd";
     repo = "tcping-rs";
     tag = finalAttrs.version;
     hash = "sha256-7VbuSGT1EGHvKoccLfd8Y5TBaPIMKzZ9eaCVrZPNz34=";
@@ -27,8 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "TCP Ping (tcping) Utility for Port Reachability";
-    homepage = "https://github.com/lvillis/tcping-rs";
-    changelog = "https://github.com/lvillis/tcping-rs/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/oksyd/tcping-rs";
+    changelog = "https://github.com/oksyd/tcping-rs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "tcping";
     maintainers = with lib.maintainers; [ heitorPB ];
diff --git a/pkgs/by-name/tr/transmission-rss/package.nix b/pkgs/by-name/tr/transmission-rss/package.nix
index 77eb892a2c52..5c8c950a83f1 100644
--- a/pkgs/by-name/tr/transmission-rss/package.nix
+++ b/pkgs/by-name/tr/transmission-rss/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage {
   pname = "transmission-rss";
 
   src = fetchFromGitHub {
-    owner = "herlon214";
+    owner = "mxfp0";
     repo = "transmission-rss";
     rev = "5bbad7a81621a194b7a8b11a56051308a7ccbf06";
     sha256 = "sha256-SkEgxinqPA9feOIF68oewVyRKv3SY6fWWZLGJeH+r4M=";
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage {
     # last successful hydra build on darwin was in 2024
     broken = stdenv.hostPlatform.isDarwin;
     description = "Add torrents to transmission based on RSS list";
-    homepage = "https://github.com/herlon214/transmission-rss";
+    homepage = "https://github.com/mxfp0/transmission-rss";
     maintainers = with lib.maintainers; [ icewind1991 ];
     license = lib.licenses.mit;
     mainProgram = "transmission-rss";
diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index b50e315ae92e..edaf14cd5632 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "trealla-prolog";
-    repo = "trealla";
+    repo = "trealla-prolog";
     rev = "v${finalAttrs.version}";
     hash = "sha256-/Jxz4vDidfctu5c+GWFZUcWDiKfG5iYsOaZ1djOpp4c=";
   };
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       (where it doesn't seem to mean anything) and also a reference to the
       Trealla region of Western Australia.
     '';
-    changelog = "https://github.com/trealla-prolog/trealla/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/trealla-prolog/trealla-prolog/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       siraben
diff --git a/pkgs/by-name/tr/trigger-control/package.nix b/pkgs/by-name/tr/trigger-control/package.nix
index ec8ab7133de1..cefc474bdc1d 100644
--- a/pkgs/by-name/tr/trigger-control/package.nix
+++ b/pkgs/by-name/tr/trigger-control/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.5.1-unstable-2024-12-16";
 
   src = fetchFromGitHub {
-    owner = "Etaash-mathamsetty";
+    owner = "BananaWorks07";
     repo = "trigger-control";
     rev = "ed9b6f994b050e8890cb73e7d2997723fdd0ca2c";
     hash = "sha256-pwI6hHae3yJpUx3v4yVLUW2t4LKQcWqiMPM9Q9NjY3Q=";
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Control the dualsense's triggers on Linux (and Windows) with a gui and C++ api";
-    homepage = "https://github.com/Etaash-mathamsetty/trigger-control";
+    homepage = "https://github.com/BananaWorks07/trigger-control";
     license = lib.licenses.mit;
     mainProgram = "trigger-control";
     maintainers = with lib.maintainers; [ azuwis ];
diff --git a/pkgs/by-name/uc/ucode/package.nix b/pkgs/by-name/uc/ucode/package.nix
index f0300d937b25..11dcec8d9476 100644
--- a/pkgs/by-name/uc/ucode/package.nix
+++ b/pkgs/by-name/uc/ucode/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.0.20250529";
 
   src = fetchFromGitHub {
-    owner = "jow-";
+    owner = "ucode-lang";
     repo = "ucode";
     rev = "v${finalAttrs.version}";
     hash = "sha256-V8WGd4rSuCtGIA5oTfnagp0Dmh5FNG87/MJSeILtbM4=";
@@ -21,16 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (fetchpatch {
-      url = "https://github.com/jow-/ucode/commit/4d81e6c13506599261208786cfe4ee068f346dcd.patch";
+      url = "https://github.com/ucode-lang/ucode/commit/4d81e6c13506599261208786cfe4ee068f346dcd.patch";
       hash = "sha256-RZhD422ue00bqam4n7jAynPDJdOzOFJnf34YbT2wH/s=";
     })
     (fetchpatch {
-      url = "https://github.com/jow-/ucode/commit/a7ead3169ebf355e66b399aca1dd3a5ce29e1e5b.patch";
+      url = "https://github.com/ucode-lang/ucode/commit/a7ead3169ebf355e66b399aca1dd3a5ce29e1e5b.patch";
       hash = "sha256-sc+jSAlix1jE9Cb4MMuqI7VHG6h+zpCL7UZ84awOL6M=";
     })
     # fix build w/ glibc-2.44
     (fetchpatch {
-      url = "https://github.com/jow-/ucode/commit/beafcff845fcdbb46308ee54422661e80300079d.patch";
+      url = "https://github.com/ucode-lang/ucode/commit/beafcff845fcdbb46308ee54422661e80300079d.patch";
       hash = "sha256-JcBk8kJHDlHLRuVR2fmsSfWqVmbFZMPF16+nPp6QFf4=";
     })
   ];
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "JavaScript-like language with optional templating";
-    homepage = "https://github.com/jow-/ucode";
+    homepage = "https://github.com/ucode-lang/ucode";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mkg20001 ];
diff --git a/pkgs/by-name/vi/vimcats/package.nix b/pkgs/by-name/vi/vimcats/package.nix
index 78fc1e4505f5..8440a5d6c6b0 100644
--- a/pkgs/by-name/vi/vimcats/package.nix
+++ b/pkgs/by-name/vi/vimcats/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.2.0";
 
   src = fetchFromGitHub {
-    owner = "mrcjkb";
+    owner = "lumen-oss";
     repo = "vimcats";
     rev = "v${finalAttrs.version}";
     hash = "sha256-Pg6vIp/2H4YyqaGKF/pvuhsD/j3hBms/+4cAbH89oKs=";
@@ -29,8 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       `vimcats` is a LuaCATS parser as well as a CLI which takes that parsed tree and converts it into vim help docs.
       It is a fork of lemmy-help that aims to support more recent LuaCATS features.
     '';
-    homepage = "https://github.com/mrcjkb/vimcats";
-    changelog = "https://github.com/mrcjkb/vimcats/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/lumen-oss/vimcats";
+    changelog = "https://github.com/lumen-oss/vimcats/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ mrcjkb ];
     mainProgram = "vimcats";
diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 0312fbb9a0c1..4f2e242a3c91 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
     hash = "sha256-BGl1LGaYRmYdG4h98HhAT7X4tXEMjlzh27nGLCY/B1c=";
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
       abstractions for building services in a consistent, modular, and
       composable way.
     '';
-    homepage = "https://github.com/facebook/wangle";
+    homepage = "https://github.com/meta/wangle";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 33670c689823..fd7b00c1cb61 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2026.07.27.00";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "watchman";
     tag = "v${finalAttrs.version}";
     hash = "sha256-cfx0hRsWDq6NTr8QvnLt/LsZ4Ja8d3lejUSgzsockp4=";
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
     # If we want to have one watchman per system, we need to have the state in
     # $HOME for reliability in face of differing TMPDIR values.
-    # https://github.com/facebook/watchman/issues/1092
+    # https://github.com/meta/watchman/issues/1092
     (lib.cmakeBool "WATCHMAN_USE_XDG_STATE_HOME" true)
 
     (lib.cmakeFeature "WATCHMAN_VERSION_OVERRIDE" finalAttrs.version)
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # fmt v12.2.0 changed the definition of its fmt/core.h header to no longer
   # include fmt/format.h, so we must pull that one in instead. vendored from
-  # https://github.com/facebook/watchman/pull/1348 with a small modification to
+  # https://github.com/meta/watchman/pull/1348 with a small modification to
   # the surrounding context in watchman/watcher/eden.cpp to avoid the changes
   # in 542ccb794647fe7bdeb59db8f54cd434db42bd30.
   patches = [ ./fmt-12.2.0-format-header.patch ];
diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 38a066611797..83ae5bc54dce 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   version = "1.27.1612021-unstable-2026-10-07";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "wdt";
     rev = "fa978c431afec70234c4cfafad4f0bc6627549d1";
     hash = "sha256-H+s0FfLYSRx7WTRR10K4TA6XXQrtXihfT7dMlbdAKjE=";
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   ];
 
   # source is expected to be named wdt
-  # https://github.com/facebook/wdt/blob/43319e59d0c77092468367cdadab37d12d7a2383/CMakeLists.txt#L238
+  # https://github.com/meta/wdt/blob/43319e59d0c77092468367cdadab37d12d7a2383/CMakeLists.txt#L238
   postUnpack = ''
     ln -s $sourceRoot wdt
   '';
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Warp speed Data Transfer";
-    homepage = "https://github.com/facebook/wdt";
+    homepage = "https://github.com/meta/wdt";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nickcao ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/wf/wfa2-lib/package.nix b/pkgs/by-name/wf/wfa2-lib/package.nix
index 423311a35115..6e3023704cce 100644
--- a/pkgs/by-name/wf/wfa2-lib/package.nix
+++ b/pkgs/by-name/wf/wfa2-lib/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.3.5";
 
   src = fetchFromGitHub {
-    owner = "smarco";
+    owner = "Marco-Sola-Lab";
     repo = "WFA2-lib";
     rev = "v${finalAttrs.version}";
     hash = "sha256-vTeSvhSt3PQ/BID6uM1CuXkQipgG7VViDexvAwV4nW8=";
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Wavefront alignment algorithm library v2";
-    homepage = "https://github.com/smarco/WFA2-lib";
+    homepage = "https://github.com/Marco-Sola-Lab/WFA2-lib";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index c55e0307e7f6..6136bc2b8b6b 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
   version = "0.9.2";
 
   src = fetchFromGitHub {
-    owner = "TibixDev";
+    owner = "winboat-org";
     repo = "winboat";
     tag = "v${finalAttrs.version}";
     hash = "sha256-B+Pbi3nQsY3sHACGoaL8PhbHrTjlQbEDgVRWabwm8Iw=";
@@ -116,8 +116,8 @@ buildNpmPackage (finalAttrs: {
   meta = {
     mainProgram = "winboat";
     description = "Run Windows apps on Linux with seamless integration";
-    homepage = "https://github.com/TibixDev/winboat";
-    changelog = "https://github.com/TibixDev/winboat/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/winboat-org/winboat";
+    changelog = "https://github.com/winboat-org/winboat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       rexies
diff --git a/pkgs/by-name/wl/wl-screenrec/package.nix b/pkgs/by-name/wl/wl-screenrec/package.nix
index ae4e9e3812d7..607b74435b40 100644
--- a/pkgs/by-name/wl/wl-screenrec/package.nix
+++ b/pkgs/by-name/wl/wl-screenrec/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.3.2";
 
   src = fetchFromGitHub {
-    owner = "russelltg";
+    owner = "rosalyntg";
     repo = "wl-screenrec";
     tag = "v${finalAttrs.version}";
     hash = "sha256-x311y/0wRBXvpmVNRh6/TbLgHYvl1y589PNRjW2NCJc=";
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "High performance wlroots screen recording, featuring hardware encoding";
-    homepage = "https://github.com/russelltg/wl-screenrec";
+    homepage = "https://github.com/rosalyntg/wl-screenrec";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     mainProgram = "wl-screenrec";
diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
index ed5b10b1dac1..0b38387cba4d 100644
--- a/pkgs/by-name/wo/workset/package.nix
+++ b/pkgs/by-name/wo/workset/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.3.0";
 
   src = fetchFromGitHub {
-    owner = "fossable";
+    owner = "cilki";
     repo = "workset";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Ryi5zLlOVNVtHhMZ5PglNFKVrrSlrcj3TOoeHKjGAic=";
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     mainProgram = "workset";
     description = "Manage git repos with working sets";
-    homepage = "https://github.com/fossable/workset";
+    homepage = "https://github.com/cilki/workset";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cilki ];
diff --git a/pkgs/by-name/wp/wprecon/package.nix b/pkgs/by-name/wp/wprecon/package.nix
index 61065ffbed67..48729c7ce4a3 100644
--- a/pkgs/by-name/wp/wprecon/package.nix
+++ b/pkgs/by-name/wp/wprecon/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "2.4.5";
 
   src = fetchFromGitHub {
-    owner = "ffx64";
+    owner = "rangelx64";
     repo = "wprecon";
     rev = version;
     hash = "sha256-23zJD3Nnkeko+J2FjPq5RA5dIjORMXvwt3wtAYiVlQs=";
@@ -24,9 +24,9 @@ buildGoModule rec {
 
   meta = {
     description = "WordPress vulnerability recognition tool";
-    homepage = "https://github.com/ffx64/wprecon";
+    homepage = "https://github.com/rangelx64/wprecon";
     # License Zero Noncommercial Public License 2.0.1
-    # https://github.com/ffx64/wprecon/blob/master/LICENSE
+    # https://github.com/rangelx64/wprecon/blob/master/LICENSE
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 552f1dac8ac4..14fd79024675 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "koxudaxi";
+    owner = "datamodel-code-generator";
     repo = "datamodel-code-generator";
     tag = finalAttrs.version;
     hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
@@ -130,8 +130,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Pydantic model and dataclasses.dataclass generator for easy conversion of JSON, OpenAPI, JSON Schema, and YAML data sources";
-    homepage = "https://github.com/koxudaxi/datamodel-code-generator";
-    changelog = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/datamodel-code-generator/datamodel-code-generator";
+    changelog = "https://github.com/datamodel-code-generator/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tochiaha ];
     mainProgram = "datamodel-codegen";
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 242e1c3033be..08de32aeaa22 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
-    repo = "dbt-core";
+    repo = "dbt";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+7q332Te3R6g8HvT1Gwa7vHo8OBmT0/E/CzunBYIvZk=";
   };
@@ -120,8 +120,8 @@ buildPythonPackage (finalAttrs: {
           adapters.dbt-postgres
         ])
     '';
-    homepage = "https://github.com/dbt-labs/dbt-core";
-    changelog = "https://github.com/dbt-labs/dbt-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/dbt-labs/dbt";
+    changelog = "https://github.com/dbt-labs/dbt/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mausch
diff --git a/pkgs/development/python-modules/usort/default.nix b/pkgs/development/python-modules/usort/default.nix
index 41a760fda6bd..061e6ea25af6 100644
--- a/pkgs/development/python-modules/usort/default.nix
+++ b/pkgs/development/python-modules/usort/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "usort";
     tag = "v${finalAttrs.version}";
     hash = "sha256-hoBk8KAml/YOscno9605I3t4z10vQPlh22wH1XHcQqY=";
@@ -51,8 +51,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Safe, minimal import sorting for Python projects";
-    homepage = "https://github.com/facebook/usort";
-    changelog = "https://github.com/facebook/usort/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/meta/usort";
+    changelog = "https://github.com/meta/usort/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "usort";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08a0e957ff59..28c8246246e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6304,7 +6304,7 @@ with pkgs;
     pname = "rocksdb";
     version = "9.10.0";
     src = fetchFromGitHub {
-      owner = "facebook";
+      owner = "meta";
       repo = pname;
       rev = "v${version}";
       hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
@@ -6315,7 +6315,7 @@ with pkgs;
     pname = "rocksdb";
     version = "8.11.4";
     src = fetchFromGitHub {
-      owner = "facebook";
+      owner = "meta";
       repo = pname;
       rev = "v${version}";
       hash = "sha256-ZrU7G3xeimF3H2LRGBDHOq936u5pH/3nGecM4XEoWc8=";
@@ -6326,7 +6326,7 @@ with pkgs;
     pname = "rocksdb";
     version = "8.3.2";
     src = fetchFromGitHub {
-      owner = "facebook";
+      owner = "meta";
       repo = pname;
       rev = "v${version}";
       hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
@@ -6337,7 +6337,7 @@ with pkgs;
     pname = "rocksdb";
     version = "7.10.2";
     src = fetchFromGitHub {
-      owner = "facebook";
+      owner = "meta";
       repo = pname;
       rev = "v${version}";
       hash = "sha256-U2ReSrJwjAXUdRmwixC0DQXht/h/6rV8SOf5e2NozIs=";
@@ -6348,7 +6348,7 @@ with pkgs;
     pname = "rocksdb";
     version = "6.23.3";
     src = fetchFromGitHub {
-      owner = "facebook";
+      owner = "meta";
       repo = pname;
       rev = "v${version}";
       hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
