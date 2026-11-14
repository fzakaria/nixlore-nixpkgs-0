From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minari: 0.5.4 -> 0.6.0
Date: Sat, 14 Nov 2026 00:06:40 +0000
Message-ID: <587901.patch.8fcd29e4738e@nixpkgs.nixlore.dev>
In-Reply-To: <587901@nixpkgs.nixlore.dev>
References: <587901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587901/commits/8fcd29e4738e61966660c033358ccd716d5f26dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Minari/compare/v0.5.4...v0.6.0

Changelog: https://github.com/Farama-Foundation/Minari/releases/tag/v0.6.0
---
 pkgs/development/python-modules/minari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
index 4c5d0bbaa7f3..39091d228c84 100644
--- a/pkgs/development/python-modules/minari/default.nix
+++ b/pkgs/development/python-modules/minari/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "minari";
-  version = "0.5.4";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Minari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bLOlhc87Ew1tq9bQA9nfTLznXuOogZoE4mcjJeMQbU0=";
+    hash = "sha256-jaChVR3t5xE0gapY9aetrrMTw2wGWRRreCAe1ET8zOM=";
   };
 
   build-system = [
