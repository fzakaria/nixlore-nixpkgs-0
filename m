From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice-vdagent: 0.22.1 -> 0.23.0
Date: Tue, 23 Sep 2025 12:49:21 +0000
Message-ID: <445532.patch.1491cf86eb40@nixpkgs.nixlore.dev>
In-Reply-To: <445532@nixpkgs.nixlore.dev>
References: <445532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445532/commits/1491cf86eb405b21e518f1a94763524de36ee661
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spice-vdagent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index c8fc1a520f55..20d3503f23ab 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -17,10 +17,10 @@
 }:
 stdenv.mkDerivation rec {
   pname = "spice-vdagent";
-  version = "0.22.1";
+  version = "0.23.0";
   src = fetchurl {
     url = "https://www.spice-space.org/download/releases/${pname}-${version}.tar.bz2";
-    hash = "sha256-k7DRWspHYsx9N5sXmnEBFJ267WK3IRL/+ys+kLEWh6A=";
+    hash = "sha256-Y+D5vVWXxGOKz9bxDXojVPWZvZ31sx5EMnDKzwfhakA=";
   };
 
   postPatch = ''
