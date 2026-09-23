From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcrc: 0.3.6 -> 0.5.0
Date: Wed, 23 Sep 2026 07:09:25 +0000
Message-ID: <566096.patch.afea9d9982a7@nixpkgs.nixlore.dev>
In-Reply-To: <566096@nixpkgs.nixlore.dev>
References: <566096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566096/commits/afea9d9982a7c47983f0d8186e2c0a6b2b9e8824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcrc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
index 25a92627b79d..aeee9ca0de26 100644
--- a/pkgs/development/python-modules/fastcrc/default.nix
+++ b/pkgs/development/python-modules/fastcrc/default.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "fastcrc";
-  version = "0.3.6";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "overcat";
     repo = "fastcrc";
     tag = "v${version}";
-    hash = "sha256-13z56Ei+++UzlXs1Kmrm0qOWbr88oPMmX7mi9fK4Gbk=";
+    hash = "sha256-sPdkVb99rikw570H5t7rj7VPdwbbI9ywSKFQYP3Jlpg=";
   };
 in
 buildPythonPackage {
@@ -29,7 +29,7 @@ buildPythonPackage {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-Z4pMDuW0gR/by3v4/dPsanhgl09tTGe6FMJr41p9/fk=";
+    hash = "sha256-beLCegktQAv72fMg7JdD8lOJ2kQW4N+fyFAMNrUGUVc=";
   };
 
   pythonImportsCheck = [ "fastcrc" ];
