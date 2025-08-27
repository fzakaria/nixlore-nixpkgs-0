From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swappy: 1.7.1 -> 1.8.0
Date: Wed, 27 Aug 2025 21:18:59 +0000
Message-ID: <437678.patch.533c81c4c17a@nixpkgs.nixlore.dev>
In-Reply-To: <437678@nixpkgs.nixlore.dev>
References: <437678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437678/commits/533c81c4c17a0f5306d33fb47e477201854384ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swappy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swappy/package.nix b/pkgs/by-name/sw/swappy/package.nix
index b2bf3b84d402..b7aafe64ea14 100644
--- a/pkgs/by-name/sw/swappy/package.nix
+++ b/pkgs/by-name/sw/swappy/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "swappy";
-  version = "1.7.1";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "jtheoof";
     repo = "swappy";
     rev = "v${version}";
-    hash = "sha256-2BNnXtvliebTJAvoicsIEcGxJYnVp1wA8cv+dXr2vJY=";
+    hash = "sha256-rPe567ajk/umfZ2HHm+pRxpbMOTyUmqd+22kwDSFMTc=";
   };
 
   nativeBuildInputs = [
