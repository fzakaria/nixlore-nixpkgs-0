From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2026-11-09 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 02:35:56 +0000
Message-ID: <596381.patch.3678bef4c864@nixpkgs.nixlore.dev>
In-Reply-To: <596381@nixpkgs.nixlore.dev>
References: <596381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596381/commits/3678bef4c86423a3a89c4301de79eff1b8226a39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 1200d15a58d9..98291542317f 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "815b2c5df84a4a82eb8fb505343f8ebde6aefc38";
-    hash = "sha256-5BEUK/+RwSk6X3/4NRY91Ef1b/vZ0nk0oObN0Y1ylz0=";
+    rev = "7410f60f26c711ee4b69e42453cb913fbfeb1922";
+    hash = "sha256-IYEd3TTQ5ROTW3oA+i5cK7aB6vpeL2/tpg22S+gU1IE=";
   };
 
   __structuredAttrs = true;
