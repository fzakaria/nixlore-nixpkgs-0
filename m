From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.affine-gaps: 0.2.3 -> 0.2.4
Date: Thu, 30 Oct 2025 16:51:33 +0000
Message-ID: <457040.patch.3ad5ed948434@nixpkgs.nixlore.dev>
In-Reply-To: <457040@nixpkgs.nixlore.dev>
References: <457040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457040/commits/3ad5ed9484347f646eded224be750ab5533daccc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gata-bio/affine-gaps/compare/v0.2.3...v0.2.4

Changelog: https://github.com/gata-bio/affine-gaps/releases/tag/v0.2.4
---
 pkgs/development/python-modules/affine-gaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/affine-gaps/default.nix b/pkgs/development/python-modules/affine-gaps/default.nix
index ac5bce042918..a71d94b2ac93 100644
--- a/pkgs/development/python-modules/affine-gaps/default.nix
+++ b/pkgs/development/python-modules/affine-gaps/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "affine-gaps";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gata-bio";
     repo = "affine-gaps";
     tag = "v${version}";
-    hash = "sha256-GP6Ahp1LQYnKp9V7jDEeFsntMC9Qav5kWm+5bSldtyM=";
+    hash = "sha256-WMH2wUqzA196FSe2TpfslQVW0PGwk7lGMRSKyfCG9rg=";
   };
 
   build-system = [ hatchling ];
