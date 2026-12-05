From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjk: 0-unstable-2026-09-29 -> 0-unstable-2026-12-01
Date: Sat, 05 Dec 2026 03:08:31 +0000
Message-ID: <597774.patch.cee1945fa922@nixpkgs.nixlore.dev>
In-Reply-To: <597774@nixpkgs.nixlore.dev>
References: <597774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597774/commits/cee1945fa9226de911165715ba7e1897b8e49e93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index 8f0a625cd4b9..8a5e32f634b4 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -50,7 +50,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openjk";
-  version = "0-unstable-2026-09-29";
+  version = "0-unstable-2026-12-01";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -58,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "JACoders";
     repo = "OpenJK";
-    rev = "260c59c2907187af555a676fe0cc798893bf7757";
-    hash = "sha256-hhktBFCJl4bwJ94XbuB/m+UUJo148fi8i8zYhu0jp7s=";
+    rev = "e0d2d8ed1901bd274dfff43bfd8ec293e069714b";
+    hash = "sha256-264C0CsZtcAZTc4A9OneKfplmhig9ofNdBoK8qJgYd4=";
   };
 
   postPatch = ''
