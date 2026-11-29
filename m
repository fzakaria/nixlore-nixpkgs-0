From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bdffont: 0.0.41 -> 0.0.42
Date: Sun, 29 Nov 2026 17:04:10 +0000
Message-ID: <595129.patch.02b89bf80d25@nixpkgs.nixlore.dev>
In-Reply-To: <595129@nixpkgs.nixlore.dev>
References: <595129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595129/commits/02b89bf80d25ae901d535a998e866fcffeb4b173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bdffont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bdffont/default.nix b/pkgs/development/python-modules/bdffont/default.nix
index de82cae40ead..b18ef48be928 100644
--- a/pkgs/development/python-modules/bdffont/default.nix
+++ b/pkgs/development/python-modules/bdffont/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bdffont";
-  version = "0.0.41";
+  version = "0.0.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TakWolf";
     repo = "bdffont-python";
     tag = finalAttrs.version;
-    hash = "sha256-Dwma4KvHFJd1DsdB2fAbfRipZJWkY0tjlSzgaCVD58o=";
+    hash = "sha256-PV383Da/yAtpfoBm7nj3l+EgZ8kt9AI/XAn1aNIh0+M=";
   };
 
   build-system = [ uv-build ];
