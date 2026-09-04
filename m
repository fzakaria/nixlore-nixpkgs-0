From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: 3.2.5 -> 3.2.6
Date: Fri, 04 Sep 2026 13:48:27 +0000
Message-ID: <559896.patch.a5966f71ce5c@nixpkgs.nixlore.dev>
In-Reply-To: <559896@nixpkgs.nixlore.dev>
References: <559896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559896/commits/a5966f71ce5ce2f75a318c53de5b7f505ec6bcdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeciv/package.nix b/pkgs/by-name/fr/freeciv/package.nix
index f45d6de79351..4851885973d2 100644
--- a/pkgs/by-name/fr/freeciv/package.nix
+++ b/pkgs/by-name/fr/freeciv/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeciv";
-  version = "3.2.5";
+  version = "3.2.6";
 
   src = fetchFromGitHub {
     owner = "freeciv";
     repo = "freeciv";
     tag = "R${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-V1EWsKdJjeo63cz9udCcKoBBAb/nEkwFXtaUPvm0R98=";
+    hash = "sha256-tclfdhD9fheHxeU/t2khNU+ppWZOLzJWfWR3f7wnBUk=";
   };
 
   postPatch = ''
