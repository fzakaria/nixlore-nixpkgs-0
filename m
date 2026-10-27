From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-daemon: 1.5.1 -> 1.6.1
Date: Tue, 27 Oct 2026 00:43:43 +0000
Message-ID: <579463.patch.d46232ad879d@nixpkgs.nixlore.dev>
In-Reply-To: <579463@nixpkgs.nixlore.dev>
References: <579463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579463/commits/d46232ad879de52ca686d4518c68120403f084c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-daemon/package.nix b/pkgs/by-name/co/commons-daemon/package.nix
index d20f3855031c..0aeec5096671 100644
--- a/pkgs/by-name/co/commons-daemon/package.nix
+++ b/pkgs/by-name/co/commons-daemon/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.1";
+  version = "1.6.1";
   pname = "commons-daemon";
 
   src = fetchurl {
     url = "mirror://apache/commons/daemon/binaries/commons-daemon-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-pw+2L45wlKKtN0qKkihfbOyP+m9+kEHGdJ2WsovcxlY=";
+    hash = "sha256-CdCCgAXl1aAMDqw4Rl/zBhlr9mOJSBmDAUVK2UrH1dU=";
   };
 
   installPhase = ''
