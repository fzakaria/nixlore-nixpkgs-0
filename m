From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partclone: 0.3.52 -> 0.3.53
Date: Wed, 11 Nov 2026 09:52:19 +0000
Message-ID: <586652.patch.89d80dcf052d@nixpkgs.nixlore.dev>
In-Reply-To: <586652@nixpkgs.nixlore.dev>
References: <586652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586652/commits/89d80dcf052d65c4ab95dc7312918f0afd510694
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/partclone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index 81984d84f63d..c6c53432d8ae 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "partclone";
-  version = "0.3.52";
+  version = "0.3.53";
 
   src = fetchFromGitHub {
     owner = "Thomas-Tsai";
     repo = "partclone";
     rev = finalAttrs.version;
-    hash = "sha256-tffPKO28Qh/6hY46HuRQP4XsSqq2sideEQGQC/SwMC8=";
+    hash = "sha256-Z60piCqbp3oA3mwCZLhy6GXEvN+Sz1GyPcBWEp1ohvA=";
   };
 
   nativeBuildInputs = [
