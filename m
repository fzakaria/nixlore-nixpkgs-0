From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.daft: remove derdennisop to maintainers
Date: Fri, 31 Jul 2026 23:42:02 +0000
Message-ID: <547932.patch.a44c1aa1384e@nixpkgs.nixlore.dev>
In-Reply-To: <547932@nixpkgs.nixlore.dev>
References: <547932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547932/commits/a44c1aa1384e34157077b7f69edf1bc81ac4a117
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index f099335f75c5..c8d0ceae2321 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -374,7 +374,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
-      derdennisop
     ];
     mainProgram = "daft";
     platforms = lib.platforms.unix;
