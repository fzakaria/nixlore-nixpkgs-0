From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distro-info-data: 0.68 -> 0.69
Date: Sat, 25 Apr 2026 12:33:05 +0000
Message-ID: <513358.patch.aefd3dcb1acf@nixpkgs.nixlore.dev>
In-Reply-To: <513358@nixpkgs.nixlore.dev>
References: <513358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513358/commits/aefd3dcb1acf60b1ff01683bdee33e16fbe6ef13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distro-info-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distro-info-data/package.nix b/pkgs/by-name/di/distro-info-data/package.nix
index da2d34ae2b71..2b3ca75e3452 100644
--- a/pkgs/by-name/di/distro-info-data/package.nix
+++ b/pkgs/by-name/di/distro-info-data/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "distro-info-data";
-  version = "0.68";
+  version = "0.69";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "distro-info-data";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-YmHC7DSRzQmuwG+R7+dsl8kdX1rbPFfG7DdNY02tyfY=";
+    hash = "sha256-EsIg+ZPTKVXHvvGnwFSgzFfn+h0JTXcYzCP4ewFM5Kc=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
