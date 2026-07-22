From: "Cal" <acc@calrichards.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tableplus: 0.1.296 -> 0.1.308
Date: Wed, 22 Jul 2026 11:24:06 +0000
Message-ID: <544511.patch.f9d8d9b43270@nixpkgs.nixlore.dev>
In-Reply-To: <544511@nixpkgs.nixlore.dev>
References: <544511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544511/commits/f9d8d9b432706440b5235c9df0aad677223ddb17
X-GitHub-Login: caliguIa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tableplus/linux.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 6a2efa8f7bba..2c3371795c79 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -19,14 +19,13 @@
   libx11,
   libxcb,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "tableplus";
-  version = "0.1.296";
+  version = "0.1.308";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20251230232124/https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-BJ+S2cBRZtehDU5DOzNEVGzhMoF4jvsNSwntoa5bnlc=";
+    hash = "sha256-sqiA+iCZrqHPIkh24JejtfBvILtZt3HN2bKf/1Sc714=";
   };
 
   nativeBuildInputs = [
