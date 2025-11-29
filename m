From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsvc: 1.4.1 -> 1.5.0
Date: Sat, 29 Nov 2025 00:34:09 +0000
Message-ID: <466112.patch.db4c3a5a92e5@nixpkgs.nixlore.dev>
In-Reply-To: <466112@nixpkgs.nixlore.dev>
References: <466112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466112/commits/db4c3a5a92e5f5879a09ab60e06b1ce3ef5e7dd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsvc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/jsvc/package.nix b/pkgs/by-name/js/jsvc/package.nix
index dbc1127ca201..1599dc89e3c7 100644
--- a/pkgs/by-name/js/jsvc/package.nix
+++ b/pkgs/by-name/js/jsvc/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsvc";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://downloads.apache.org//commons/daemon/source/commons-daemon-${finalAttrs.version}-src.tar.gz";
-    sha256 = "sha256-yPsiNFbqbfDGHzxlr7So8sZt395BABYEJ7jOmLEhUTE=";
+    hash = "sha256-raWZNsdFI6Lw8+KdW74I3pVdCe/Wq9hRKPPELq3/ymw=";
   };
 
   buildInputs = [ commonsDaemon ];
