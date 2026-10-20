From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wcmatch: 10.2.1 -> 11.1
Date: Tue, 20 Oct 2026 02:36:58 +0000
Message-ID: <576204.patch.596371f3a600@nixpkgs.nixlore.dev>
In-Reply-To: <576204@nixpkgs.nixlore.dev>
References: <576204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576204/commits/596371f3a60034c884ae0c69c780fc753b3d2d39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wcmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wcmatch/default.nix b/pkgs/development/python-modules/wcmatch/default.nix
index fd18691a47ff..c7d68a502cdd 100644
--- a/pkgs/development/python-modules/wcmatch/default.nix
+++ b/pkgs/development/python-modules/wcmatch/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "wcmatch";
-  version = "10.2.1";
+  version = "11.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7KxwpccOYrqFS3gxjToUCOhlH48cluWDd0O3Gqak+5I=";
+    hash = "sha256-8rbw+tb14lcUmHI/yzyPrN0Pug3ME58x0y9ZLrZIFT4=";
   };
 
   nativeBuildInputs = [ hatchling ];
