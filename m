From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] minor tweak
Date: Sun, 05 Apr 2026 00:29:36 +0000
Message-ID: <506802.patch.b6349860c8e6@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/b6349860c8e63c9396334d3876f0b40a565c4f2a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 432ef77c1d69..82e71860c796 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -22,7 +22,7 @@
 }:
 
 assert (cppSupport && mpiSupport) -> allowUnsupported;
-assert (threadsafe && (cppSupport || mpiSupport || fortranSupport)) -> allowUnsupported;
+assert (threadsafe && (cppSupport || fortranSupport || mpiSupport)) -> allowUnsupported;
 
 # See https://github.com/HDFGroup/hdf5/blob/develop/CMakeLists.txt
 # for valid versions
