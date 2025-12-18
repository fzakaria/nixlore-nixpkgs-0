From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] karakeep: use pnpm fetcher v 3 for more consistent hashes
Date: Thu, 18 Dec 2025 10:24:08 +0000
Message-ID: <471957.patch.eb9b64b5f164@nixpkgs.nixlore.dev>
In-Reply-To: <471957@nixpkgs.nixlore.dev>
References: <471957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471957/commits/eb9b64b5f164a6a050b16ff57c966e87f73fbab9
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index fa61101c532a..517d0c9ceeaa 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -64,8 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-    fetcherVersion = 1;
-    hash = "sha256-p2J7GBncw+ZQBNBcPwPh5TfzNi1LO4oEnUJQXlqw+gQ=";
+    fetcherVersion = 3;
+    hash = "sha256-LEdI9chVuOli4XiA0VRV9h8L3ho0IRbPsXtAyQM6Du8=";
   };
   buildPhase = ''
     runHook preBuild
