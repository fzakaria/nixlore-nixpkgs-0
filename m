From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zombietrackergps: remove rec
Date: Tue, 05 Aug 2025 04:20:01 +0000
Message-ID: <431086.patch.12bc7a5e5da3@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086/commits/12bc7a5e5da3f5fcc5581484e6db43d0120ee3a8
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/zombietrackergps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/zombietrackergps/default.nix b/pkgs/applications/gis/zombietrackergps/default.nix
index 801095b6e7b1..dc297841eba5 100644
--- a/pkgs/applications/gis/zombietrackergps/default.nix
+++ b/pkgs/applications/gis/zombietrackergps/default.nix
@@ -6,13 +6,13 @@
   cmake,
   libsForQt5,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zombietrackergps";
   version = "1.15";
 
   src = fetchFromGitLab {
     owner = "ldutils-projects";
-    repo = pname;
+    repo = "zombietrackergps";
     # latest revision is not tagged upstream, use commit sha in the meantime
     #rev = "v_${version}";
     rev = "cc75d5744965cc6973323f5bb77f00b0b0153dce";
