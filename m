From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halo: 2.26.1 -> 2.27.0
Date: Wed, 14 Oct 2026 10:54:16 +0000
Message-ID: <573968.patch.ff2f5154de42@nixpkgs.nixlore.dev>
In-Reply-To: <573968@nixpkgs.nixlore.dev>
References: <573968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573968/commits/ff2f5154de42cd0a13ffc3ceb5d4a89dcbb780e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
index 84005637312e..306602d1d490 100644
--- a/pkgs/by-name/ha/halo/package.nix
+++ b/pkgs/by-name/ha/halo/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "halo";
-  version = "2.26.1";
+  version = "2.27.0";
   src = fetchurl {
     url = "https://github.com/halo-dev/halo/releases/download/v${finalAttrs.version}/halo-${finalAttrs.version}.jar";
-    hash = "sha256-eh1uoIAOiUBnKquZpzKLe9lSDil2dxaVlDKABKQZkbw=";
+    hash = "sha256-0xUeqXxLjR1FJRSUd1NaP1xscTk5vlkuF6Hcb5u9SJI=";
   };
 
   nativeBuildInputs = [
