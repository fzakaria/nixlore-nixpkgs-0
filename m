From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bloodyad: 2.5.5 -> 2.5.7
Date: Fri, 30 Oct 2026 09:05:51 +0000
Message-ID: <580879.patch.2cd89e3aa953@nixpkgs.nixlore.dev>
In-Reply-To: <580879@nixpkgs.nixlore.dev>
References: <580879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580879/commits/2cd89e3aa9536741e837f74df963313123f9f92e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CravateRouge/bloodyAD/compare/v2.5.5...v2.5.7

Changelog: https://github.com/CravateRouge/bloodyAD/releases/tag/v2.5.7
---
 pkgs/development/python-modules/bloodyad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 5df83922f062..3875ea44bb0a 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bloodyad";
-  version = "2.5.5";
+  version = "2.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "bloodyAD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J4vQX8z6mqSkwnonNOVYJZGyA63p5QdIkRAiiSld6yg=";
+    hash = "sha256-Z/yvjraALxhodCFQtLPmyXEz0qT3BBC7Nq5Qlv2OM2s=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
