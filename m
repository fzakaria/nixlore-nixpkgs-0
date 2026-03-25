From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-gui: 3.0.19 -> 3.0.22
Date: Wed, 25 Mar 2026 02:12:11 +0000
Message-ID: <503219.patch.8f2ae1d2b5ba@nixpkgs.nixlore.dev>
In-Reply-To: <503219@nixpkgs.nixlore.dev>
References: <503219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503219/commits/8f2ae1d2b5ba1b1028dff35af83c1e6475b746fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
index 38d97e356b51..27ee469cb575 100644
--- a/pkgs/by-name/se/seadrive-gui/package.nix
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-gui";
-  version = "3.0.19";
+  version = "3.0.22";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gT0GKDy/tsQex3LNcBgMdZL2obtvU1BE4EAAIvIFiHM=";
+    hash = "sha256-1RvNJMMPqxsHJx61lvbdpuKgmyo0r66cAMj5uk58AT4=";
   };
 
   # Fix cmake modernization warning.
