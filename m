From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman: add nftables to wrapper
Date: Sat, 23 Aug 2025 21:47:58 +0000
Message-ID: <436296.patch.6e6ca4e39622@nixpkgs.nixlore.dev>
In-Reply-To: <436296@nixpkgs.nixlore.dev>
References: <436296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436296/commits/6e6ca4e3962293754720f49686c4a224bd76530a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index fe1029619d86..c6910f73bc6f 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -27,6 +27,7 @@
   fuse-overlayfs,
   util-linux,
   iptables,
+  nftables,
   iproute2,
   catatonit,
   gvproxy,
@@ -45,6 +46,7 @@ let
       fuse-overlayfs
       util-linux
       iptables
+      nftables
       iproute2
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
