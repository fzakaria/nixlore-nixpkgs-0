From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fotowall: fix source hash
Date: Sat, 07 Nov 2026 09:38:54 +0000
Message-ID: <584357.patch.1bb52452e316@nixpkgs.nixlore.dev>
In-Reply-To: <584357@nixpkgs.nixlore.dev>
References: <584357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584357/commits/1bb52452e316eff3640950df019c3626ad8ca495
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fotowall/fotowall/compare/66921aa0a5e18846d88a06f14178dbc123938941...v1.1.4

Hydra: https://hydra.nixos.org/build/350189855
---
 pkgs/by-name/fo/fotowall/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fotowall/package.nix b/pkgs/by-name/fo/fotowall/package.nix
index cc2ac03f56dd..901472c173bc 100644
--- a/pkgs/by-name/fo/fotowall/package.nix
+++ b/pkgs/by-name/fo/fotowall/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "fotowall";
     repo = "fotowall";
     rev = "v${version}";
-    hash = "sha256-1aFHHt1DtjtEF5NievhlzVR1JbUS+3W98Klfi5bcPSk=";
+    hash = "sha256-9v8ybq+zKGiS5PT/88SYg9lXBclE3bj57FDL3uf4Eqc=";
   };
 
   nativeBuildInputs = [
