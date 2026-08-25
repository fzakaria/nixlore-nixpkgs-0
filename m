From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simgear: 2024.1.6-rc1 -> 2024.1.7
Date: Tue, 25 Aug 2026 11:38:36 +0000
Message-ID: <556382.patch.fb489eec9306@nixpkgs.nixlore.dev>
In-Reply-To: <556382@nixpkgs.nixlore.dev>
References: <556382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556382/commits/fb489eec9306198d30c7047f15e810ff5e9c1c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 3ad9309f076f..69508c14f92a 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simgear";
-  version = "2024.1.6-rc1";
+  version = "2024.1.7";
 
   src = fetchFromGitLab {
     owner = "flightgear";
     repo = "simgear";
     tag = finalAttrs.version;
-    hash = "sha256-uj8yVJNjAsrO0ydL5xMVtRRqx+5mXZ60qrPW2BAHl0g=";
+    hash = "sha256-GC8cAUREtdXZHgx6pxxbU3MhhMe3mhpGeO4ieS8XibI=";
   };
 
   nativeBuildInputs = [ cmake ];
