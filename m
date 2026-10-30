From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.misoc: use finalAttrs
Date: Fri, 30 Oct 2026 10:45:48 +0000
Message-ID: <580918.patch.9b05f27f9daf@nixpkgs.nixlore.dev>
In-Reply-To: <580918@nixpkgs.nixlore.dev>
References: <580918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580918/commits/9b05f27f9daf85a6106a81c897c30b8dcf5cfd11
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index 744befe829c9..a6b138a34cb6 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -14,7 +14,7 @@
   numpy,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "misoc";
   version = "0.12-unstable-2025-10-03";
   format = "setuptools";
@@ -47,4 +47,4 @@ buildPythonPackage {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
