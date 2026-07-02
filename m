From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-audio: add undeclared pyyaml dependency
Date: Thu, 02 Jul 2026 22:23:32 +0000
Message-ID: <537964.patch.aa3aea3241a4@nixpkgs.nixlore.dev>
In-Reply-To: <537964@nixpkgs.nixlore.dev>
References: <537964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537964/commits/aa3aea3241a4d392cec493cfcab73e05ca1003bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-audio/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
index 1c407c1e4d3b..8613419900bb 100644
--- a/pkgs/development/python-modules/pyannote-audio/default.nix
+++ b/pkgs/development/python-modules/pyannote-audio/default.nix
@@ -24,6 +24,7 @@
   pyannote-pipeline,
   pyannoteai-sdk,
   pytorch-metric-learning,
+  pyyaml,
   safetensors,
   speechbrain,
   tensorboardx,
@@ -61,11 +62,6 @@ buildPythonPackage (finalAttrs: {
     hatch-vcs
   ];
 
-  pythonRelaxDeps = [
-    "torch"
-    "torchaudio"
-    "torchcodec"
-  ];
   dependencies = [
     asteroid-filterbanks
     einops
@@ -81,6 +77,7 @@ buildPythonPackage (finalAttrs: {
     pyannote-pipeline
     pyannoteai-sdk
     pytorch-metric-learning
+    pyyaml
     safetensors
     speechbrain
     tensorboardx
