From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11
Date: Sat, 11 Apr 2026 21:19:12 +0000
Message-ID: <509090.patch.5728c77d1685@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090/commits/5728c77d1685925037ba07bc04fb08ca183faeda
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/v2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index 8e9091292f35..177244656c29 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -17,13 +17,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "${finalAttrs.passthru.prettyName}-unwrapped";
   # nixpkgs-update: no auto update
-  version = "0-unstable-2025-11-15";
+  version = "0-unstable-2026-04-11";
 
   src = fetchFromGitHub {
     owner = "open-watcom";
     repo = "open-watcom-v2";
-    rev = "fe2ddbd2e5833a85d9ccd3937b304f3f41e44f98";
-    hash = "sha256-jv7d5DopGZDnVFQX/t0D9cZSTwgMvcb4kqCnLJSWmNI=";
+    rev = "e724d4a0e7cc1593ae2430e07a62352b7852dd68";
+    hash = "sha256-Xu0oCNO8WyIwe12CjDWXP+2LUzexZcw6Rgzpb80M5cA=";
   };
 
   postPatch = ''
