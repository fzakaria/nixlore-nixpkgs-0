From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotnine: 0.15.8 -> 0.15.9
Date: Thu, 05 Nov 2026 00:09:34 +0000
Message-ID: <583389.patch.a28531f40c98@nixpkgs.nixlore.dev>
In-Reply-To: <583389@nixpkgs.nixlore.dev>
References: <583389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583389/commits/a28531f40c9857363416dca4ce37a319d45e129c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/plotnine/compare/v0.15.8...v0.15.9

Changelog: https://github.com/has2k1/plotnine/releases/tag/v0.15.9
---
 pkgs/development/python-modules/plotnine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index cca26afb0d66..4232e2137827 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plotnine";
-  version = "0.15.8";
+  version = "0.15.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "has2k1";
     repo = "plotnine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-maPKbS8+RPuZFMi1vgiQNWOB0VbHoCviOx5NtmM6VVQ=";
+    hash = "sha256-aVumAwsa10ttSa9FduujvPXDlaPH19JxT2EYHdIFYTU=";
   };
 
   build-system = [ setuptools-scm ];
