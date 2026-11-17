From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.countryinfo: 1.0.1 -> 1.1.0
Date: Tue, 17 Nov 2026 03:50:54 +0000
Message-ID: <589302.patch.345fe712b45b@nixpkgs.nixlore.dev>
In-Reply-To: <589302@nixpkgs.nixlore.dev>
References: <589302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589302/commits/345fe712b45b7d9aa7f31454c4b815ca742807b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/countryinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
index 6fd60d242d3c..30dbf9d89f54 100644
--- a/pkgs/development/python-modules/countryinfo/default.nix
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "countryinfo";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "porimol";
     repo = "countryinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PE9XiVH6XE+OSySL5Lo0MPWyIEX8xgeHQB7MttMfmz8=";
+    hash = "sha256-tfikzmndpLmiph3eq6AEfQtb5w7L/wclLCnrrUFbAxU=";
   };
 
   pythonRelaxDeps = [ "typer" ];
