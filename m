From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-mono: 0.061 -> 0.062
Date: Tue, 13 Jan 2026 14:44:47 +0000
Message-ID: <479706.patch.6f1431a08477@nixpkgs.nixlore.dev>
In-Reply-To: <479706@nixpkgs.nixlore.dev>
References: <479706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479706/commits/6f1431a084772697103ed3718dcce33fbbbdecac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julia-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/julia-mono/package.nix b/pkgs/by-name/ju/julia-mono/package.nix
index 374e1e9f2d66..3346ed6856e5 100644
--- a/pkgs/by-name/ju/julia-mono/package.nix
+++ b/pkgs/by-name/ju/julia-mono/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "JuliaMono-ttf";
-  version = "0.061";
+  version = "0.062";
 
   src = fetchzip {
     url = "https://github.com/cormullion/juliamono/releases/download/v${version}/${pname}.tar.gz";
     stripRoot = false;
-    hash = "sha256-3DSjrTipIwP6HJF+flGCY9ArhWMJv6piBiiExRP6c7I=";
+    hash = "sha256-f9hjo3B4q2WBl0j86fHny8bYUqldYSC0pP4uoWOI8Zk=";
   };
 
   installPhase = ''
