From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uritools: 6.0.2 -> 6.1.0
Date: Fri, 01 May 2026 22:04:06 +0000
Message-ID: <515635.patch.8ab875f0dffc@nixpkgs.nixlore.dev>
In-Reply-To: <515635@nixpkgs.nixlore.dev>
References: <515635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515635/commits/8ab875f0dffc5756c49e4364e6fb558e446d8340
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uritools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uritools/default.nix b/pkgs/development/python-modules/uritools/default.nix
index 4c6de860c585..785095fbdd5e 100644
--- a/pkgs/development/python-modules/uritools/default.nix
+++ b/pkgs/development/python-modules/uritools/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "uritools";
-  version = "6.0.2";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TWccO4yiMKXUfvpfimk/PQFTHzj09SMXApm+c0zJhRs=";
+    hash = "sha256-vpfkUlKOekLvCk32g2Td13gz6YLFusXNz+4VyB9l6Ws=";
   };
 
   build-system = [ setuptools ];
