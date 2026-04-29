From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kserve: 0.17.0 -> 0.18.0
Date: Wed, 29 Apr 2026 21:34:43 +0000
Message-ID: <514869.patch.249589917bf0@nixpkgs.nixlore.dev>
In-Reply-To: <514869@nixpkgs.nixlore.dev>
References: <514869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514869/commits/249589917bf0881fcd03a4ac105a53cc3f83222c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kserve/kserve/compare/v0.17.0...v0.18.0

Changelog: https://github.com/kserve/kserve/releases/tag/v0.18.0
---
 pkgs/development/python-modules/kserve/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index f16660f4c420..e0503d4b0f23 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -59,14 +59,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kserve";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kserve";
     repo = "kserve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gLYYuIy43cuXrCvjjXLHMim0m/EAwaivLdFhKuUdeX0=";
+    hash = "sha256-qmv6DzYA/c/uGS4LNTdn3PnzhtLrhprF6r9ccngsUTU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/kserve";
