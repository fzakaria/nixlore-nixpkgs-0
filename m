From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.karton-config-extractor: 2.3.2 -> 3.0.0
Date: Sat, 21 Nov 2026 20:55:13 +0000
Message-ID: <591469.patch.a309b9404fd0@nixpkgs.nixlore.dev>
In-Reply-To: <591469@nixpkgs.nixlore.dev>
References: <591469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591469/commits/a309b9404fd08b2a7eec7750bbcd8acce0997e01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-config-extractor/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-config-extractor/default.nix b/pkgs/development/python-modules/karton-config-extractor/default.nix
index 07a17acc4668..af12f7e0766d 100644
--- a/pkgs/development/python-modules/karton-config-extractor/default.nix
+++ b/pkgs/development/python-modules/karton-config-extractor/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "karton-config-extractor";
-  version = "2.3.2";
+  version = "3.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-config-extractor";
     tag = "v${version}";
-    hash = "sha256-JtR4Vwm0Qd6SNf2h872+fPTB4cegpuh1QH0wYSVGRgY=";
+    hash = "sha256-EhvMPlwrKlh5M1R0mVBiSdFhPQiYjWSUKEMt200o3mI=";
   };
 
   propagatedBuildInputs = [
