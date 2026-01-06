From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: use pnpm fetcher v 3 for more consistent hashes
Date: Tue, 06 Jan 2026 20:13:32 +0000
Message-ID: <477539.patch.2d98ad54a52d@nixpkgs.nixlore.dev>
In-Reply-To: <477539@nixpkgs.nixlore.dev>
References: <477539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477539/commits/2d98ad54a52d1bde886934d05778be15c08bb6cd
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb9b64b5f164a6a050b16ff57c966e87f73fbab9)

Reason: Fixed hash in bump to v0.29.3
---
 pkgs/by-name/ka/karakeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 23b55e6d60f5..7805c84f23d6 100644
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
