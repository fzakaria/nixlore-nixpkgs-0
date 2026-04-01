From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: init kaynetik
Date: Wed, 01 Apr 2026 11:21:36 +0000
Message-ID: <505665.patch.5b199ff7dd40@nixpkgs.nixlore.dev>
In-Reply-To: <505665@nixpkgs.nixlore.dev>
References: <505665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505665/commits/5b199ff7dd40ade512c2cfbbc8320deead963803
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 nixos/modules/services/security/yubikey-agent.nix | 1 +
 pkgs/by-name/ag/age-plugin-yubikey/package.nix    | 1 +
 pkgs/by-name/ag/age/package.nix                   | 5 ++++-
 pkgs/by-name/at/atuin/package.nix                 | 1 +
 pkgs/by-name/ba/bazel-buildtools/package.nix      | 1 +
 pkgs/by-name/ba/bazelisk/package.nix              | 5 ++++-
 pkgs/by-name/ez/eza/package.nix                   | 1 +
 pkgs/by-name/k9/k9s/package.nix                   | 1 +
 pkgs/by-name/la/lazygit/package.nix               | 1 +
 pkgs/by-name/po/podman-compose/package.nix        | 5 ++++-
 pkgs/by-name/po/podman-desktop/package.nix        | 1 +
 pkgs/by-name/ri/ripgrep/package.nix               | 1 +
 pkgs/by-name/so/sops/package.nix                  | 1 +
 pkgs/by-name/tf/tflint/package.nix                | 5 ++++-
 pkgs/by-name/tf/tfsec/package.nix                 | 1 +
 pkgs/by-name/tm/tmux/package.nix                  | 1 +
 pkgs/by-name/wi/wireguard-tools/package.nix       | 1 +
 pkgs/by-name/wi/wireguard-ui/package.nix          | 5 ++++-
 pkgs/by-name/zo/zoxide/package.nix                | 1 +
 19 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
index 0cfc34b13553..7b3be280e0c0 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -14,6 +14,7 @@ in
   meta.maintainers = with lib.maintainers; [
     philandstuff
     rawkode
+    kaynetik
   ];
 
   options = {
diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 283b2256231b..597c2bdfd7af 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       kranzes
       vtuan10
       adamcstephens
+      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index ecbb1d9d5309..d3ef5ec2a066 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -80,6 +80,9 @@ buildGoModule (finalAttrs: {
     description = "Modern encryption tool with small explicit keys";
     license = lib.licenses.bsd3;
     mainProgram = "age";
-    maintainers = with lib.maintainers; [ tazjin ];
+    maintainers = with lib.maintainers; [
+      tazjin
+      kaynetik
+    ];
   };
 })
diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index a4c9eb14f64b..fbe5ec0b89f1 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       sciencentistguy
       _0x4A6F
       rvdp
+      kaynetik
     ];
     mainProgram = "atuin";
   };
diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index 8426f09a67a3..143a674ab3be 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -41,6 +41,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       elasticdog
+      kaynetik
     ];
     teams = [ lib.teams.bazel ];
   };
diff --git a/pkgs/by-name/ba/bazelisk/package.nix b/pkgs/by-name/ba/bazelisk/package.nix
index f499de78c6ea..3155d4372068 100644
--- a/pkgs/by-name/ba/bazelisk/package.nix
+++ b/pkgs/by-name/ba/bazelisk/package.nix
@@ -32,6 +32,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/bazelbuild/bazelisk";
     changelog = "https://github.com/bazelbuild/bazelisk/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ elasticdog ];
+    maintainers = with lib.maintainers; [
+      elasticdog
+      kaynetik
+    ];
   };
 })
diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index 19293a765010..ba6171163dbe 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -75,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       cafkafk
       _9glenda
       sigmasquadron
+      kaynetik
     ];
     platforms = with lib.platforms; unix ++ windows;
   };
diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index c1e7558875b5..37759f5c43b2 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -78,6 +78,7 @@ buildGoModule (finalAttrs: {
       qjoly
       devusb
       ryan4yin
+      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 8274bb89d241..a76d68852fe5 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -46,6 +46,7 @@ buildGoModule (finalAttrs: {
       khaneliman
       starsep
       sigmasquadron
+      kaynetik
     ];
     mainProgram = "lazygit";
   };
diff --git a/pkgs/by-name/po/podman-compose/package.nix b/pkgs/by-name/po/podman-compose/package.nix
index d0169a667af0..01654d3c70cf 100644
--- a/pkgs/by-name/po/podman-compose/package.nix
+++ b/pkgs/by-name/po/podman-compose/package.nix
@@ -43,7 +43,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/containers/podman-compose";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.sikmir ];
+    maintainers = with lib.maintainers; [
+      sikmir
+      kaynetik
+    ];
     teams = [ lib.teams.podman ];
     mainProgram = "podman-compose";
   };
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 07c668f7b55c..ae7c66d7e09a 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       booxter
+      kaynetik
     ];
     inherit (electron.meta) platforms;
     mainProgram = "podman-desktop";
diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index 69d06b695139..6f73c6662b66 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       globin
       ma27
       zowoq
+      kaynetik
     ];
     mainProgram = "rg";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index ef2b6bcb5509..1ca994f2f58f 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -66,6 +66,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       Scrumplex
       mic92
+      kaynetik
     ];
     license = lib.licenses.mpl20;
   };
diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index bd873fcaa6b5..cfe01d58999e 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -61,6 +61,9 @@ buildGo125Module (finalAttrs: {
     homepage = "https://github.com/terraform-linters/tflint";
     changelog = "https://github.com/terraform-linters/tflint/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ momeemt ];
+    maintainers = with lib.maintainers; [
+      momeemt
+      kaynetik
+    ];
   };
 })
diff --git a/pkgs/by-name/tf/tfsec/package.nix b/pkgs/by-name/tf/tfsec/package.nix
index 13515402aab7..ba0640878a39 100644
--- a/pkgs/by-name/tf/tfsec/package.nix
+++ b/pkgs/by-name/tf/tfsec/package.nix
@@ -38,6 +38,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
+      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index d3907e4b164e..82bff08133d7 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ethancedwards8
       fpletz
+      kaynetik
     ];
   };
 })
diff --git a/pkgs/by-name/wi/wireguard-tools/package.nix b/pkgs/by-name/wi/wireguard-tools/package.nix
index 025e1b9912b7..83f30ed50d46 100644
--- a/pkgs/by-name/wi/wireguard-tools/package.nix
+++ b/pkgs/by-name/wi/wireguard-tools/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zx2c4
       ma27
+      kaynetik
     ];
     mainProgram = "wg";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/wi/wireguard-ui/package.nix b/pkgs/by-name/wi/wireguard-ui/package.nix
index 0c96cf6d288a..916ec10327a4 100644
--- a/pkgs/by-name/wi/wireguard-ui/package.nix
+++ b/pkgs/by-name/wi/wireguard-ui/package.nix
@@ -75,7 +75,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ngoduykhanh/wireguard-ui";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    maintainers = with lib.maintainers; [
+      bot-wxt1221
+      kaynetik
+    ];
     mainProgram = "wireguard-ui";
   };
 })
diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index 877ea5379d04..4927ade45dc5 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       SuperSandro2000
       matthiasbeyer
       ryan4yin
+      kaynetik
     ];
     mainProgram = "zoxide";
   };
