From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildah: replace `util-linux` with `util-linuxMinimal`
Date: Wed, 03 Sep 2025 09:03:32 +0000
Message-ID: <439789.patch.952e78e25b69@nixpkgs.nixlore.dev>
In-Reply-To: <439789@nixpkgs.nixlore.dev>
References: <439789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439789/commits/952e78e25b698f0ed271262db39f4ef4eb281e83
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buildah/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
index 1bea128830d7..01aa02dffa84 100644
--- a/pkgs/development/tools/buildah/wrapper.nix
+++ b/pkgs/development/tools/buildah/wrapper.nix
@@ -11,7 +11,7 @@
   conmon, # Container runtime monitor
   slirp4netns, # User-mode networking for unprivileged namespaces
   fuse-overlayfs, # CoW for images, much faster than default vfs
-  util-linux, # nsenter
+  util-linuxMinimal, # nsenter
   iptables,
   aardvark-dns,
   netavark,
@@ -28,7 +28,7 @@ let
       conmon
       slirp4netns
       fuse-overlayfs
-      util-linux
+      util-linuxMinimal
       iptables
     ]
     ++ extraPackages
