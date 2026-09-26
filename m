From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riotx: 1.15.0 -> 1.15.1
Date: Sat, 26 Sep 2026 02:36:17 +0000
Message-ID: <567038.patch.180f84786643@nixpkgs.nixlore.dev>
In-Reply-To: <567038@nixpkgs.nixlore.dev>
References: <567038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567038/commits/180f84786643fbe936a4f13ecff6f40cd1da47a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riotx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
index 9d8a6f8a73b0..2392ac6025da 100644
--- a/pkgs/by-name/ri/riotx/package.nix
+++ b/pkgs/by-name/ri/riotx/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "riotx";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchzip {
     url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-${finalAttrs.version}.zip";
-    hash = "sha256-CozuLIkWrRX/b8a+LvEF3r/CwO8JnmLzTsxy5USIU9U=";
+    hash = "sha256-IotoZsbwttfrb2I4bqPf/MPzZOThNazovz9U7qJ2i7s=";
   };
 
   nativeBuildInputs = [
