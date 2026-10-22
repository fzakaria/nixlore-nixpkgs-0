From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dislocker: update `passthru.updateScript`
Date: Thu, 22 Oct 2026 04:55:00 +0000
Message-ID: <577186.patch.3baf808366b4@nixpkgs.nixlore.dev>
In-Reply-To: <577186@nixpkgs.nixlore.dev>
References: <577186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577186/commits/3baf808366b4810c42351c29e384e1922173b9aa
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream started tagging new releases recently, so stop updating to the
latest commit.
---
 pkgs/by-name/di/dislocker/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index b2e06ca3a448..ae69d537814e 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -36,9 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true; # runs some sanity checks against crypto library bindings
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Read BitLocker encrypted partitions in Linux";
