From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torchrl: 0.11.1 -> 0.13.1
Date: Sun, 07 Jun 2026 21:26:05 +0000
Message-ID: <529262.patch.f00e1199dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <529262@nixpkgs.nixlore.dev>
References: <529262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529262/commits/f00e1199dbe2cebb4b3ccf34d34cbc4f96b1666e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.11.1...v0.13.1

Changelog: https://github.com/pytorch/rl/releases/tag/v0.13.1
---
 pkgs/development/python-modules/torchrl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index fdc32563e15e..7a8f43834926 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -75,14 +75,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchrl";
-  version = "0.11.1";
+  version = "0.13.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1S/A9zb6hlRYIV8Jf1lQ31TzxuA16lDiQHTu+Y6WSQk=";
+    hash = "sha256-S0jfngqmRQwIVGHM72KUnp/TlR2js+QLRpsX6abiv84=";
   };
 
   postPatch = ''
