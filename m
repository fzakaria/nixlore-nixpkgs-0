From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drasl: 3.4.3 -> 3.4.4
Date: Wed, 01 Jul 2026 00:11:57 +0000
Message-ID: <537237.patch.fe59ef25daf7@nixpkgs.nixlore.dev>
In-Reply-To: <537237@nixpkgs.nixlore.dev>
References: <537237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537237/commits/fe59ef25daf78d9ed40dbb1dec550e8552a7b9f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drasl/package.nix b/pkgs/by-name/dr/drasl/package.nix
index 49bf56f79376..6277aae2d512 100644
--- a/pkgs/by-name/dr/drasl/package.nix
+++ b/pkgs/by-name/dr/drasl/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "drasl";
-  version = "3.4.3";
+  version = "3.4.4";
 
   src = fetchFromGitHub {
     owner = "unmojang";
     repo = "drasl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kisClBALEESxuGh2gtwCyB02/SrYvabouaApho7z7GY=";
+    hash = "sha256-GHwgN1yWf/xav2t03/09x/U0c6fRBDmEn0mDIv+V9ic=";
   };
 
   nativeBuildInputs = [
