From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgconf-unwrapped: 3.0.10 -> 3.0.11
Date: Tue, 24 Nov 2026 13:52:55 +0000
Message-ID: <592578.patch.ff3f43e8049f@nixpkgs.nixlore.dev>
In-Reply-To: <592578@nixpkgs.nixlore.dev>
References: <592578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592578/commits/ff3f43e8049f6094236afab29095ff2d8a67d7ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 2f3387af8d50..74ad76922611 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkgconf";
-  version = "3.0.10";
+  version = "3.0.11";
 
   # fetchFromGitHub isn't used because it's unavailable during bootstrapping
   src = fetchurl {
     url = "https://github.com/pkgconf/pkgconf/archive/refs/tags/pkgconf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-EYGKJfJzATLzslisi+ToL4O52wOhqZpsKc0BuU/J0xA=";
+    hash = "sha256-0sigll1bgNzEVMyZmtXtuL+8TY5lzeem8Zpct+yvM3c=";
   };
 
   outputs = [
