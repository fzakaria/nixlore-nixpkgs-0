From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gol: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 01:45:49 +0000
Message-ID: <475461.patch.047f1e1453f1@nixpkgs.nixlore.dev>
In-Reply-To: <475461@nixpkgs.nixlore.dev>
References: <475461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475461/commits/047f1e1453f1def5f77be52868e0955a59e94e5f
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-YD28YX0RKuxOEWuK12ToOnFFrUPqA9xZ+EmsCt1fDPI= -> sha256-0FxPSrEJqonxti0whkJeFMmWdG0ydLLUvM8b8txCwJA=
---
 pkgs/by-name/go/gol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index b8d1225f438e..7db02ed66321 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-AnPm5Mooww9kAMWLnM36z8DVRGfIIEiqUE65tgNuKm8=";
   };
 
-  mvnHash = "sha256-YD28YX0RKuxOEWuK12ToOnFFrUPqA9xZ+EmsCt1fDPI=";
+  mvnHash = "sha256-0FxPSrEJqonxti0whkJeFMmWdG0ydLLUvM8b8txCwJA=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
