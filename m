From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: 26.10.0 -> 26.11.0
Date: Wed, 11 Nov 2026 16:41:22 +0000
Message-ID: <586804.patch.ce417f32b9ca@nixpkgs.nixlore.dev>
In-Reply-To: <586804@nixpkgs.nixlore.dev>
References: <586804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586804/commits/ce417f32b9cac5bc48816c41396793a0aac2ac9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/poppler/poppler/-/raw/master/NEWS

diff: https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.10.0...poppler-26.11.0
(cherry picked from commit 0fd8173b0230bf7e6b3be5b828ca9c626d38f9de)
---
 pkgs/development/libraries/poppler/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index d345ce53e4c5..51a133d65185 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -59,13 +59,13 @@ let
     domain = "gitlab.freedesktop.org";
     owner = "poppler";
     repo = "test";
-    rev = "48b6219b84fc0a708040cb279d51095cc4e1c603";
-    hash = "sha256-2eH4dZs2J0CeTWrXOYEHb0Xnpfa7tX8mi7AX2E9D41U=";
+    rev = "0ef006dca68d2206387eca1d36ae06733812e387";
+    hash = "sha256-Ws6WTEa7fU9a5SO+f1yIKvOi4VHrRDP4CD1X8xafK+c=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "poppler-${suffix}";
-  version = "26.10.0";
+  version = "26.11.0";
 
   outputs = [
     "out"
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Z5LLfGkgUAeth9LpNs7MWzox+sKatU/8MXX9trKmzjU=";
+    hash = "sha256-QcMmgBYK3fWo3XqDDkhpwB6fa+4au5HkT6vRup14KPs=";
   };
 
   nativeBuildInputs = [
