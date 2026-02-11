From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltatouch: 2.25.1 -> 2.35.0
Date: Wed, 11 Feb 2026 05:50:07 +0000
Message-ID: <489327.patch.a6eb9e6448c1@nixpkgs.nixlore.dev>
In-Reply-To: <489327@nixpkgs.nixlore.dev>
References: <489327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489327/commits/a6eb9e6448c13f67784e1c74971842155582d054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/lk108/deltatouch/compare/v2.25.1...v2.35.0

Changelog: https://codeberg.org/lk108/deltatouch/src/tag/v2.35.0/CHANGELOG
---
 pkgs/by-name/de/deltatouch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
index 97d579abf41e..8c2b289ed306 100644
--- a/pkgs/by-name/de/deltatouch/package.nix
+++ b/pkgs/by-name/de/deltatouch/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltatouch";
-  version = "2.25.1";
+  version = "2.35.0";
 
   src = fetchFromCodeberg {
     owner = "lk108";
     repo = "deltatouch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0+5wZCadYHmZjp/Za0LmK7FWq9nfyhXZFAx0lGqfRK0=";
+    hash = "sha256-6jzGwOkO14P7rZSBGZ6/Mzda/PM6ZVQeUCb7yfQtbkQ=";
   };
 
   nativeBuildInputs = [
