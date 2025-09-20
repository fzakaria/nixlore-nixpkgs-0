From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove cartr
Date: Sat, 20 Sep 2025 15:42:11 +0000
Message-ID: <444676.patch.850a7b6f3c05@nixpkgs.nixlore.dev>
In-Reply-To: <444676@nixpkgs.nixlore.dev>
References: <444676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444676/commits/850a7b6f3c05a463136c9d1f567e6dda70f4ccfe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/444672
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/rp/rpiboot/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 465a7f392869..6ee7316e3ae3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4265,12 +4265,6 @@
     github = "carlthome";
     githubId = 1595907;
   };
-  cartr = {
-    email = "carter.sande@duodecima.technology";
-    github = "cartr";
-    githubId = 5241813;
-    name = "Carter Sande";
-  };
   casaca = {
     name = "J McNutt";
     email = "jmacasac@hotmail.com";
diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 373362a2c02c..d89e816161f7 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
     mainProgram = "rpiboot";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      cartr
       flokli
       stv0g
     ];
