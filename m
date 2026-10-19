From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jc: 1.26.0 -> 1.26.3
Date: Mon, 19 Oct 2026 01:16:18 +0000
Message-ID: <575810.patch.da234cdbc62d@nixpkgs.nixlore.dev>
In-Reply-To: <575810@nixpkgs.nixlore.dev>
References: <575810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575810/commits/da234cdbc62d3746c4114bd567b541affe5e571d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
index 53fbc0fccc18..d68752724bae 100644
--- a/pkgs/development/python-modules/jc/default.nix
+++ b/pkgs/development/python-modules/jc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "jc";
-  version = "1.26.0";
+  version = "1.26.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jc";
     tag = "v${version}";
-    hash = "sha256-y0N/8bX9huORpHmiQpOj73+UKyOE/irrVJstIodVVyU=";
+    hash = "sha256-2D3VcbgNnuyocS7jspQWm+FL5N9YA/NfT1YB9NPWLX0=";
   };
 
   propagatedBuildInputs = [
