From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmpc: 1.3.1 -> 1.4.0
Date: Sat, 28 Mar 2026 21:35:23 +0000
Message-ID: <504502.patch.60ccf4b126d3@nixpkgs.nixlore.dev>
In-Reply-To: <504502@nixpkgs.nixlore.dev>
References: <504502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504502/commits/60ccf4b126d3e90c75d38b50dccbb54c922c4d16
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.multiprecision.org/mpc/download.html
---
 pkgs/by-name/li/libmpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmpc/package.nix b/pkgs/by-name/li/libmpc/package.nix
index cbfc47befa40..35328cc0023c 100644
--- a/pkgs/by-name/li/libmpc/package.nix
+++ b/pkgs/by-name/li/libmpc/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmpc";
-  version = "1.3.1"; # to avoid clash with the MPD client
+  version = "1.4.0"; # to avoid clash with the MPD client
 
   src = fetchurl {
-    url = "mirror://gnu/mpc/mpc-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-q2QkkvXPiCt0qgy3MM1BCoHtzb7IlRg86TDnBsHHWbg=";
+    url = "mirror://gnu/mpc/mpc-${finalAttrs.version}.tar.xz";
+    hash = "sha256-MhCzpUaxywDClso2CJHXdA7m/wbesCono1sgzTwLsaU=";
   };
 
   strictDeps = true;
