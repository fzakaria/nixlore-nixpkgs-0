From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygitguardian: 1.35.0 -> 1.36.0
Date: Fri, 30 Oct 2026 09:07:12 +0000
Message-ID: <580885.patch.7e93209d91ae@nixpkgs.nixlore.dev>
In-Reply-To: <580885@nixpkgs.nixlore.dev>
References: <580885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580885/commits/7e93209d91ae4d288d715cbcdbbebda2b57eeb3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GitGuardian/py-gitguardian/compare/v1.35.0...v1.36.0

Changelog: https://github.com/GitGuardian/py-gitguardian/blob/v1.36.0/CHANGELOG.md
---
 pkgs/development/python-modules/pygitguardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
index 4620d3962690..13361448c4db 100644
--- a/pkgs/development/python-modules/pygitguardian/default.nix
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pygitguardian";
-  version = "1.35.0";
+  version = "1.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "py-gitguardian";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AJ4efKUNBImBBiEFTDAW9YxPLzhhuHJBQTFfUiZZbrs=";
+    hash = "sha256-t1T5Xp+qMLURBNbvZ/Rpjr3ZP4J1DtBaYuTnUO0SIec=";
   };
 
   build-system = [ pdm-backend ];
