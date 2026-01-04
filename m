From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] karakeep: use pnpm fetcher v 3 for more consistent hashes
Date: Sun, 04 Jan 2026 21:36:57 +0000
Message-ID: <476961.patch.abbb3a1e7fa1@nixpkgs.nixlore.dev>
In-Reply-To: <476961@nixpkgs.nixlore.dev>
References: <476961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476961/commits/abbb3a1e7fa19a2f428aa3383d672a6dbfc157ba
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb9b64b5f164a6a050b16ff57c966e87f73fbab9)
---
 pkgs/by-name/ka/karakeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 135d0d0a3218..8505455b3682 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-    fetcherVersion = 1;
-    hash = "sha256-p2J7GBncw+ZQBNBcPwPh5TfzNi1LO4oEnUJQXlqw+gQ=";
+    fetcherVersion = 3;
+    hash = "sha256-LEdI9chVuOli4XiA0VRV9h8L3ho0IRbPsXtAyQM6Du8=";
   };
   buildPhase = ''
     runHook preBuild
