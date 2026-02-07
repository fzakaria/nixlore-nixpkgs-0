From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lichess-external-engine: remove redundancy in installPhase
Date: Sat, 07 Feb 2026 11:39:26 +0000
Message-ID: <487931.patch.0d0ee3f2807f@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/0d0ee3f2807ff8c0f167db8235580c9b54d5f6b2
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 4357a47f384e..5bb1b00e08b3 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -22,10 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/bin
     install -Dm755 example-provider.py $out/bin/lichess-external-engine
-
     runHook postInstall
   '';
 
