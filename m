From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.np2kai: 0-unstable-2026-06-19 -> 0-unstable-2026-08-24
Date: Mon, 31 Aug 2026 17:53:11 +0000
Message-ID: <558485.patch.5e900ade4c95@nixpkgs.nixlore.dev>
In-Reply-To: <558485@nixpkgs.nixlore.dev>
References: <558485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558485/commits/5e900ade4c95fc7273790cc0a88ee4031f829d46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/np2kai.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
index b5a7edf8d4d5..8686bdb93216 100644
--- a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "0-unstable-2026-06-19";
+  version = "0-unstable-2026-08-24";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "e2dc9046aa5c786fcfbfb87e883457e421026e31";
-    hash = "sha256-35LWLk4U1B1NjXN94QN5nsMMXCmo+VKOVWhzFdZ79oc=";
+    rev = "d1a40352e24f943a91966c48211c92e6eb07f3a5";
+    hash = "sha256-3uAXxdaymzDY98eUqZij7YdCjfE5ob9Ug1dNwUUHxIo=";
     fetchSubmodules = true;
   };
 
