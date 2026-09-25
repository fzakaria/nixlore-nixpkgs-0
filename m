From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-config-extractor: 2.3.1 -> 2.3.2
Date: Fri, 25 Sep 2026 08:31:31 +0000
Message-ID: <566761.patch.209515ad4906@nixpkgs.nixlore.dev>
In-Reply-To: <566761@nixpkgs.nixlore.dev>
References: <566761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566761/commits/209515ad49064785ac1062b43ea3a81c20f4fa4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-config-extractor/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-config-extractor/default.nix b/pkgs/development/python-modules/karton-config-extractor/default.nix
index f0eedcab8029..07a17acc4668 100644
--- a/pkgs/development/python-modules/karton-config-extractor/default.nix
+++ b/pkgs/development/python-modules/karton-config-extractor/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "karton-config-extractor";
-  version = "2.3.1";
+  version = "2.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-config-extractor";
     tag = "v${version}";
-    hash = "sha256-a9wSw25q0blgAkR2s3brW7jGHJSLjx1yXjMmhMJNUFk=";
+    hash = "sha256-JtR4Vwm0Qd6SNf2h872+fPTB4cegpuh1QH0wYSVGRgY=";
   };
 
   propagatedBuildInputs = [
