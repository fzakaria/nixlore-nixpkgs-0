From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wev: 1.0.0-unstable-2022-09-14 -> 1.1.0
Date: Fri, 29 Aug 2025 09:30:33 +0000
Message-ID: <438192.patch.0c20865373bb@nixpkgs.nixlore.dev>
In-Reply-To: <438192@nixpkgs.nixlore.dev>
References: <438192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438192/commits/0c20865373bba806fa5c84d545eb23b55ffbb8e8
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wev/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wev/package.nix b/pkgs/by-name/we/wev/package.nix
index 1c7dba63dbf8..4bfbace8c38a 100644
--- a/pkgs/by-name/we/wev/package.nix
+++ b/pkgs/by-name/we/wev/package.nix
@@ -10,15 +10,15 @@
   libxkbcommon,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wev";
-  version = "1.0.0-unstable-2022-09-14";
+  version = "1.1.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "wev";
-    rev = "83de8e931ab04ce3322a58b359d8effa7901b21c";
-    sha256 = "sha256-lNFgjRXO/ZbcXJF06DykPoJJ6/a8ZfVA6g95i+rNdWs=";
+    rev = finalAttrs.version;
+    hash = "sha256-0ZA44dMDuVYfplfutOfI2EdPNakE9KnOuRfk+CEDCRk=";
   };
 
   strictDeps = true;
@@ -51,4 +51,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     mainProgram = "wev";
   };
-}
+})
