From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breaktimer: bump electron to 44
Date: Tue, 20 Oct 2026 18:45:38 +0000
Message-ID: <576503.patch.d442264a5567@nixpkgs.nixlore.dev>
In-Reply-To: <576503@nixpkgs.nixlore.dev>
References: <576503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576503/commits/d442264a5567678e7e0e9bffbebe24ab16e92d8a
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breaktimer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breaktimer/package.nix b/pkgs/by-name/br/breaktimer/package.nix
index bb6672bdb549..79b2c28931f7 100644
--- a/pkgs/by-name/br/breaktimer/package.nix
+++ b/pkgs/by-name/br/breaktimer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   copyDesktopItems,
-  electron_42,
+  electron_44,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
@@ -13,7 +13,7 @@
 }:
 
 let
-  electron = electron_42;
+  electron = electron_44;
   nodejs = nodejs_24;
   description = "Cross-platform desktop app for managing periodic breaks";
 in
