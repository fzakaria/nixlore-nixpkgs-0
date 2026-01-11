From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.inform: 1.35 -> 1.36
Date: Sun, 11 Jan 2026 09:55:47 +0000
Message-ID: <478973.patch.1d127d34c1ba@nixpkgs.nixlore.dev>
In-Reply-To: <478973@nixpkgs.nixlore.dev>
References: <478973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478973/commits/1d127d34c1badc869dd95c5bda9e04ef2ed07528
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
index 6b493f57b73d..401371343052 100644
--- a/pkgs/development/python-modules/inform/default.nix
+++ b/pkgs/development/python-modules/inform/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "inform";
-  version = "1.35";
+  version = "1.36";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "inform";
     tag = "v${version}";
-    hash = "sha256-FQc8R4MJ5RKJi70ADboy2Lw6IwLaI3hup60GcnPxV60=";
+    hash = "sha256-x2xLEcywMaYhq/SWPVu48zTHJW3/MWujjr4y6/uEClU=";
   };
 
   nativeBuildInputs = [ flit-core ];
