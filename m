From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchrl: 0.9.1 -> 0.9.2
Date: Sat, 19 Jul 2025 14:49:07 +0000
Message-ID: <426683.patch.545a9748e008@nixpkgs.nixlore.dev>
In-Reply-To: <426683@nixpkgs.nixlore.dev>
References: <426683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426683/commits/545a9748e0087d914cffbb886df6f83c10a69114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/refs/tags/v0.9.1...refs/tags/v0.9.2

Changelog: https://github.com/pytorch/rl/releases/tag/v0.9.2
---
 pkgs/development/python-modules/torchrl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index f12d2dae9421..8f2f72a4dcd1 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -64,14 +64,14 @@
 
 buildPythonPackage rec {
   pname = "torchrl";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "rl";
     tag = "v${version}";
-    hash = "sha256-afaWDX5lIAoGTfrBSqrktYoA1S4hv6ogBaKYHc8dQ6E=";
+    hash = "sha256-6rU5+J70T0E7+60jihsjwlLls8jJlxKi3nmrL0xm2c0=";
   };
 
   build-system = [
