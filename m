From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop caniko
Date: Tue, 13 Oct 2026 21:14:01 +0000
Message-ID: <573772.patch.753d911ef31b@nixpkgs.nixlore.dev>
In-Reply-To: <573772@nixpkgs.nixlore.dev>
References: <573772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573772/commits/753d911ef31b0c07dcfba6864566790072301206
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are not currently a member of the NixOS/maintainers group,
presumably having removed themselves.

Last merged PR was 2026-07-13, last opened PR was 2026-09-26.
---
 maintainers/maintainer-list.nix                        | 10 ----------
 pkgs/by-name/co/comfyui/package.nix                    |  1 -
 pkgs/by-name/gi/gitlab-ci-linter/package.nix           |  2 +-
 pkgs/by-name/go/goose-cli/package.nix                  |  1 -
 pkgs/development/python-modules/spandrel/default.nix   |  2 +-
 .../python-modules/torch/source/default.nix            |  1 -
 pkgs/development/python-modules/torchaudio/default.nix |  1 -
 pkgs/development/python-modules/torchcodec/default.nix |  1 -
 8 files changed, 2 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff3b66bfbf2e..64f2bc0dc3b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4751,16 +4751,6 @@
     githubId = 289492;
     name = "Philip Horger";
   };
-  caniko = {
-    email = "gpg@rotas.mozmail.com";
-    github = "caniko";
-    githubId = 29519599;
-    name = "Can H. Tartanoglu";
-    keys = [
-      { fingerprint = "DF95 1EC0 9B8F 8094 C616  5589 1D63 6EDE 97DC 0280"; }
-      { fingerprint = "818D 507F 1E62 139F 8A17  EAA6 4623 DEA0 6FDA CFE1"; }
-    ];
-  };
   canndrew = {
     email = "shum@canndrew.org";
     github = "canndrew";
diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 327004db4017..d8baa6c9b7ca 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -187,7 +187,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "comfyui";
     maintainers = with lib.maintainers; [
-      caniko
       SuperSandro2000
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
index 75232b7df528..289309d33099 100644
--- a/pkgs/by-name/gi/gitlab-ci-linter/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = ".gitlab-ci.yml lint helper tool";
     homepage = "https://gitlab.com/orobardet/gitlab-ci-linter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ caniko ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "gitlab-ci-linter";
   };
 })
diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index a407b0d9cb2f..318b5365dde6 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -155,7 +155,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       thardin
       brittonr
       miniharinn
-      caniko
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
index 84745a46e9b4..d8deec681d00 100644
--- a/pkgs/development/python-modules/spandrel/default.nix
+++ b/pkgs/development/python-modules/spandrel/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage (finalAttrs: {
     description = "PyTorch architecture support for super-resolution, restoration, and inpainting models";
     homepage = "https://github.com/chaiNNer-org/spandrel";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ caniko ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d462c1cd428b..f74add5383b8 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -791,7 +791,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     homepage = "https://pytorch.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      caniko
       GaetanLepage
       LunNova # esp. for ROCm
       teh
diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index d32064e0da90..94ea4041ae3e 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -173,7 +173,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       lib.platforms.linux ++ lib.optionals (!cudaSupport && !rocmSupport) lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       GaetanLepage
-      caniko
       junjihashimoto
     ];
   };
diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index cd8934ea9992..0eef5b5754e5 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -184,7 +184,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       GaetanLepage
-      caniko
     ];
   };
 })
