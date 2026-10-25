From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] sbclPackages.fuse: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:26 +0000
Message-ID: <578828.patch.d4fcdcb85e0b@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/d4fcdcb85e0b4b01ab94342b57d4d7c5c9503dbb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 783215a74c4a..ec911d0913ed 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -170,6 +170,7 @@ let
           ;
         nativeBuildInputs = [ pkgs.fuse ];
         nativeLibs = [ pkgs.fuse ];
+        meta.broken = true; # stuck on fuse2
       };
 
       cl-containers = build-asdf-system {
