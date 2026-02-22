From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ncps: sort imports
Date: Sun, 22 Feb 2026 08:43:18 +0000
Message-ID: <492975.patch.a22abe63a384@nixpkgs.nixlore.dev>
In-Reply-To: <492975@nixpkgs.nixlore.dev>
References: <492975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492975/commits/a22abe63a38433a053b37b3b8c22aecc3b331313
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 48c27d66d60b..d50fe4676b88 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -9,12 +9,12 @@
   mariadb,
   minio,
   minio-client,
+  nix-update-script,
+  nixosTests,
   postgresql,
   python3,
   redis,
   writeShellScriptBin,
-  nixosTests,
-  nix-update-script,
 }:
 
 let
