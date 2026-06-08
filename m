From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyrule: 1.0.1 -> 1.1.0
Date: Mon, 08 Jun 2026 07:02:33 +0000
Message-ID: <529414.patch.f4f3dfabfb89@nixpkgs.nixlore.dev>
In-Reply-To: <529414@nixpkgs.nixlore.dev>
References: <529414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529414/commits/f4f3dfabfb893ae977f1d429f58cc5bf498daab7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyrule/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyrule/default.nix b/pkgs/development/python-modules/hyrule/default.nix
index 197c9c00f5c5..987d35a0d460 100644
--- a/pkgs/development/python-modules/hyrule/default.nix
+++ b/pkgs/development/python-modules/hyrule/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hyrule";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hylang";
     repo = "hyrule";
     tag = version;
-    hash = "sha256-nyB2vsXR1yiSzp1r/UCCQwM5FfIa4P8obTcWSu7JFoA=";
+    hash = "sha256-9h6Jo+etK5DBeQ5CzClnvBnaH3TvY9/9jW9zbVbEJLQ=";
   };
 
   build-system = [ setuptools ];
