From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svtplay-dl: 4.197 -> 4.199
Date: Wed, 07 Oct 2026 07:02:47 +0000
Message-ID: <571202.patch.f4ae092a93da@nixpkgs.nixlore.dev>
In-Reply-To: <571202@nixpkgs.nixlore.dev>
References: <571202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571202/commits/f4ae092a93dabdb40afd68939b0161da361b4feb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svtplay-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svtplay-dl/package.nix b/pkgs/by-name/sv/svtplay-dl/package.nix
index 3e5410ca199b..8aa29940ec19 100644
--- a/pkgs/by-name/sv/svtplay-dl/package.nix
+++ b/pkgs/by-name/sv/svtplay-dl/package.nix
@@ -22,7 +22,7 @@ let
     requests-mock
     ;
 
-  version = "4.197";
+  version = "4.199";
 
 in
 
@@ -35,7 +35,7 @@ buildPythonApplication {
     owner = "spaam";
     repo = "svtplay-dl";
     tag = version;
-    hash = "sha256-UR8tJBv+rZPtw9jXefoUTJfP3dciparOhZs7CnajHy4=";
+    hash = "sha256-anPYRC/BDJnLtuVBaGHmU4K6e4xw/ZvDeUMXes508Kg=";
   };
 
   build-system = [ setuptools ];
