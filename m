From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2026-01-08 -> 0-unstable-2026-05-08
Date: Sun, 10 May 2026 14:12:22 +0000
Message-ID: <518711.patch.4ceb9efbb030@nixpkgs.nixlore.dev>
In-Reply-To: <518711@nixpkgs.nixlore.dev>
References: <518711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518711/commits/4ceb9efbb03033c9194ad3c96ca72ce70eef546a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 17c26fa96fae..eeab9c237007 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2026-01-08";
+  version = "0-unstable-2026-05-08";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "160b086abe03cd34a8a375d7fbe47b24308d1f38";
-    hash = "sha256-ymn+BUTTzyHquPn4hvuoA3y1owFj8LVrmsPu2cdkFQ8=";
+    rev = "c253ec1d6804afbcdf250f5cc37ae1194bba7bd2";
+    hash = "sha256-KO7VTxomhrnwzFlkkXSoP0eh3NRShBD4srW5W6temxo=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
