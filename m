From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] lichess-external-engine: remove doBuild
Date: Sat, 07 Feb 2026 11:39:25 +0000
Message-ID: <487931.patch.fc74b2885a9a@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/fc74b2885a9a3a79a1a1698605ebde5ddf8c0a95
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 04b69c7ca720..4357a47f384e 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -20,8 +20,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests
   ];
 
-  doBuild = false;
-
   installPhase = ''
     runHook preInstall
 
