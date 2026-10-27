From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dislocker: update `passthru.updateScript`
Date: Tue, 27 Oct 2026 02:26:04 +0000
Message-ID: <579490.patch.dc217626d064@nixpkgs.nixlore.dev>
In-Reply-To: <579490@nixpkgs.nixlore.dev>
References: <579490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579490/commits/dc217626d0648a7d55af0ca1a40d2a69c03859a3
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream started tagging new releases recently, so stop updating to the
latest commit.

(cherry picked from commit 3baf808366b4810c42351c29e384e1922173b9aa)
---
 pkgs/by-name/di/dislocker/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 4f4fa87db2a9..ae54c1bb7d45 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -30,9 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Read BitLocker encrypted partitions in Linux";
