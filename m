From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mplfinance: 0.12.7a7 -> 0.12.10b0
Date: Fri, 22 Aug 2025 18:31:34 +0000
Message-ID: <435946.patch.a9c550be4426@nixpkgs.nixlore.dev>
In-Reply-To: <435946@nixpkgs.nixlore.dev>
References: <435946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435946/commits/a9c550be4426c041c09c1e2d32a83f0183ef3583
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
index a49b2a8afcc4..c4aadcaefe82 100644
--- a/pkgs/development/python-modules/mplfinance/default.nix
+++ b/pkgs/development/python-modules/mplfinance/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "mplfinance";
-  version = "0.12.7a7";
+  version = "0.12.10b0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pATiprTELt8GrEkeKjILPfpdNDVoex5t+Mc+6Gg7cPY=";
+    hash = "sha256-faFQtYUapRGa1uBrVeSDOLYZu2dz8bhd9d5npf/ZF78=";
   };
 
   propagatedBuildInputs = [
