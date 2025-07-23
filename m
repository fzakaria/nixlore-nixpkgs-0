From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed: 1.21.1 -> 1.22.2
Date: Wed, 23 Jul 2025 18:41:19 +0000
Message-ID: <427832.patch.e953535c2b1e@nixpkgs.nixlore.dev>
In-Reply-To: <427832@nixpkgs.nixlore.dev>
References: <427832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427832/commits/e953535c2b1e690f6a5e973b9ac936bf8bd15dc1
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcements:
- https://lists.gnu.org/archive/html/info-gnu/2025-07/msg00008.html
- https://lists.gnu.org/archive/html/info-gnu/2025-08/msg00001.html
- https://lists.gnu.org/archive/html/info-gnu/2025-08/msg00007.html
---
 pkgs/by-name/ed/ed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
index 334b5ddc35a1..5ecd7b6cf6f3 100644
--- a/pkgs/by-name/ed/ed/package.nix
+++ b/pkgs/by-name/ed/ed/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ed";
-  version = "1.21.1";
+  version = "1.22.2";
 
   src = fetchurl {
     url = "mirror://gnu/ed/ed-${finalAttrs.version}.tar.lz";
-    hash = "sha256-1tDHGSsCsFGckCqTcZBT6GWt5aeEo7Mn2T2IhFeyPEs=";
+    hash = "sha256-9Y0VJCBW4Vr3bxPzTGDYkPoqLVywq++RwRXk2DeU/+M=";
   };
 
   nativeBuildInputs = [ lzip ];
