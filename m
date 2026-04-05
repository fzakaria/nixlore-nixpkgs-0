From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] typo fix comment
Date: Sun, 05 Apr 2026 00:29:49 +0000
Message-ID: <506802.patch.195b7a3c4742@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/195b7a3c4742978934ebff3ac5b0d06ff6d9c4ac
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 2ac7c9faab71..18a37dd239a7 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vhsBjOQgzvz6+RbPrR6rRFBXFGkWJNCFjdzWFbu1/ik=";
   };
 
-  # make build reproducible, note CMAKE_HOST_SYSTEM a read-only internal variable
+  # make build reproducible, note CMAKE_HOST_SYSTEM is a read-only internal variable
   # and we cannot override it via CMAKE variables
   postPatch = ''
     substituteInPlace src/H5build_settings.cmake.c.in src/libhdf5.settings.in \
