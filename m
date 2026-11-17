From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: 1.41.0 -> 1.43.0
Date: Tue, 17 Nov 2026 12:22:56 +0000
Message-ID: <589492.patch.a6d5eac8a4d2@nixpkgs.nixlore.dev>
In-Reply-To: <589492@nixpkgs.nixlore.dev>
References: <589492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589492/commits/a6d5eac8a4d2f527ef3d33f5b3ff9aed8b7b15d1
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index f3532a96da1a..eadbf511ccba 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.41.0";
+  version = "1.43.0";
 
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-Gh3M7zhEBve61nAgAQ+3pVIGG5tkJGC1V6lDP7suV+o=";
+    hash = "sha256-kZZ6h7x/3DpeB5tl44fARcXc0okbjOKONDhVx2IzHr0=";
     fetchSubmodules = true;
   };
 
