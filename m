From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] jetbrains.mps: 2026.1 -> 2026.1.2
Date: Sat, 31 Oct 2026 12:08:38 +0000
Message-ID: <581386.patch.315c17751623@nixpkgs.nixlore.dev>
In-Reply-To: <581386@nixpkgs.nixlore.dev>
References: <581386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581386/commits/315c177516233f09e1415f3944e1f8dda22f7aa0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Different versions and package structure on master
---
 .../editors/jetbrains/ides/mps.nix            | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
index b1836760c11e..7adb9c266dd9 100644
--- a/pkgs/applications/editors/jetbrains/ides/mps.nix
+++ b/pkgs/applications/editors/jetbrains/ides/mps.nix
@@ -12,20 +12,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2.tar.gz";
+      hash = "sha256-KVAZUyqve4Tg52bzDlmMlhUqZiT0mmctAo5YZ3VoLVw=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2.tar.gz";
+      hash = "sha256-KVAZUyqve4Tg52bzDlmMlhUqZiT0mmctAo5YZ3VoLVw=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/mps/2025.3/MPS-2025.3-macos.dmg";
-      hash = "sha256-whYAjKkF79mrknHflZnvOOy2bLosYUguelZDSuPt3uY=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2-macos.dmg";
+      hash = "sha256-Xq7L4EYHQJoqRnNGxcGLgUEZxrsoI21uvc7108woPc0=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1-macos-aarch64.dmg";
-      hash = "sha256-5VtPS26/vCKa+mfDAQKgd9x5A+Cqv39Kz+2EKkgul+I=";
+      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2-macos-aarch64.dmg";
+      hash = "sha256-0wl/g5fafmQJ4B6qV2DU+ABECq+QrFkf3fXYqw3Leac=";
     };
   };
   # update-script-end: urls
@@ -39,8 +39,8 @@ mkJetBrainsProduct {
   product = "MPS";
 
   # update-script-start: version
-  version = "2026.1";
-  buildNumber = "261.25134.779";
+  version = "2026.1.2";
+  buildNumber = "261.27258.1085";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
