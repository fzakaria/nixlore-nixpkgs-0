From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-04-21 -> 0-unstable-2026-05-01
Date: Fri, 01 May 2026 19:33:36 +0000
Message-ID: <515580.patch.308434e44e63@nixpkgs.nixlore.dev>
In-Reply-To: <515580@nixpkgs.nixlore.dev>
References: <515580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515580/commits/308434e44e631962007875b42d8d4fcb01c0cca0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index a36b1788da6e..6f4ce57a2d7e 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-04-21";
+  version = "0-unstable-2026-05-01";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "01022024bc001987ac69308c8a5d1b2b4063f239";
-    hash = "sha256-vsy4oi0iK8P2UTk0C6X9j5ItOxIYJ2xuGXOAm4uioIA=";
+    rev = "31c4dcb406b26a18e86e0b88232696ee476b5705";
+    hash = "sha256-brbk5/ujjmwbiTLk3gwyIZP9ihupg6dxjVV/eeztg0o=";
     fetchSubmodules = true;
   };
 
