From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: 26.11.0 -> 26.12.0
Date: Sat, 05 Dec 2026 15:48:45 +0000
Message-ID: <597983.patch.af5d35d0d152@nixpkgs.nixlore.dev>
In-Reply-To: <597983@nixpkgs.nixlore.dev>
References: <597983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597983/commits/af5d35d0d15285350436c37ad348c62a48465bcb
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/poppler/poppler/-/raw/poppler-26.12.0/NEWS

diff: https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.11.0...poppler-26.12.0
---
 pkgs/development/libraries/poppler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 8a9f9c7ac88b..2199a63b4749 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -65,7 +65,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "poppler-${suffix}";
-  version = "26.11.0";
+  version = "26.12.0";
 
   outputs = [
     "out"
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${finalAttrs.version}.tar.xz";
-    hash = "sha256-QcMmgBYK3fWo3XqDDkhpwB6fa+4au5HkT6vRup14KPs=";
+    hash = "sha256-HBXztM55DjC8PE0y2Y77BopNSHAYIOo3fSV87Qg74CQ=";
   };
 
   nativeBuildInputs = [
