From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karakeep: v0.27.1 -> v0.29.3
Date: Tue, 06 Jan 2026 20:13:31 +0000
Message-ID: <477539.patch.b454070f5487@nixpkgs.nixlore.dev>
In-Reply-To: <477539@nixpkgs.nixlore.dev>
References: <477539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477539/commits/b454070f5487a8a40a309c9f60f0a886efaf1fae
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog from upstream https://github.com/karakeep-app/karakeep/releases

0.29.3

Well. Upgrading Nextjs one more time to patch CVE-2025-67779.

0.29.2

Upgrading Nextjs to patch two new vulnerabilities in react CVE-2025-55184 & CVE-2025-55183. This is on top of the critical vulnerability (CVE-2025-66478) that was patched in 0.29.1.

(cherry picked from commit 9776a531569c8dcb9e754e34c7f5db4c40cca9b9)
---
 pkgs/by-name/ka/karakeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 7805c84f23d6..23b55e6d60f5 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-    fetcherVersion = 3;
-    hash = "sha256-LEdI9chVuOli4XiA0VRV9h8L3ho0IRbPsXtAyQM6Du8=";
+    fetcherVersion = 1;
+    hash = "sha256-p2J7GBncw+ZQBNBcPwPh5TfzNi1LO4oEnUJQXlqw+gQ=";
   };
   buildPhase = ''
     runHook preBuild
