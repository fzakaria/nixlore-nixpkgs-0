From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2026-03-21 -> 0.13.0-unstable-2026-05-09
Date: Fri, 10 Apr 2026 17:36:17 +0000
Message-ID: <508693.patch.4916bfbaf8c1@nixpkgs.nixlore.dev>
In-Reply-To: <508693@nixpkgs.nixlore.dev>
References: <508693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508693/commits/4916bfbaf8c158c94fdfd205f1a8edc762ad3dcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 559eb44f74f3..d44395613d4c 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2026-03-21";
+  version = "0.13.0-unstable-2026-05-09";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "594ec7e1205450ff0753d19f0724bbe8b380465d";
-    sha256 = "sha256-a496Ayas2IsP3K320EXc/7VDAtrqUzF8OaKNKBWf8lQ=";
+    rev = "4767a8ed97c57e4bb2ecf60fd72e345f58dfa3fc";
+    sha256 = "sha256-ZwPy1Et0ftCX8haogRSOUm1et2pvYZxvdsuM74acu6Q=";
   };
 
   sourceRoot = "${src.name}/klippy";
