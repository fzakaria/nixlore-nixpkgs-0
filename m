From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.acunetix: migrate to finalAttrs
Date: Mon, 09 Feb 2026 02:07:03 +0000
Message-ID: <488554.patch.036e46bf7e22@nixpkgs.nixlore.dev>
In-Reply-To: <488554@nixpkgs.nixlore.dev>
References: <488554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488554/commits/036e46bf7e2274f133875b5476cd82dce07019e5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acunetix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/acunetix/default.nix b/pkgs/development/python-modules/acunetix/default.nix
index f8a464853bc1..855d5c906feb 100644
--- a/pkgs/development/python-modules/acunetix/default.nix
+++ b/pkgs/development/python-modules/acunetix/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "acunetix";
   version = "0.0.7";
   pyproject = true;
@@ -38,4 +38,4 @@ buildPythonPackage {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
