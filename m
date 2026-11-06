From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.torchvision: 0.29.1 -> 0.29.2
Date: Fri, 06 Nov 2026 23:52:21 +0000
Message-ID: <584207.patch.6de26bfe7d6a@nixpkgs.nixlore.dev>
In-Reply-To: <584207@nixpkgs.nixlore.dev>
References: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207/commits/6de26bfe7d6a8f8fd70eb92bc284fbcc1fa74f7b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/vision/compare/v0.29.1...v0.29.2

Changelog: https://github.com/pytorch/vision/releases/tag/v0.29.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torchvision/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index ab32b127225f..2016bcd15b6c 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -28,14 +28,14 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "torchvision";
-  version = "0.29.1";
+  version = "0.29.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "vision";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iy9IWqC72BMhWmuz1vKHOpZIMitZkIFcdIy6lLjVCFs=";
+    hash = "sha256-rNWO8wyofMEmd5cB8NbmpDKUQioup5sukygXbqayPMk=";
   };
 
   nativeBuildInputs = [
