From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nfs-ganesha: add btrfs-utils to inputs
Date: Fri, 10 Oct 2025 13:03:20 +0000
Message-ID: <450676.patch.43137fcbdb55@nixpkgs.nixlore.dev>
In-Reply-To: <450676@nixpkgs.nixlore.dev>
References: <450676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450676/commits/43137fcbdb55325ce16f300264e6b4c9f6b19f50
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows for the detection of BTRFS subvolumes
---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index a916ab1c85fd..5626abc7cb8a 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -7,6 +7,7 @@
   sphinx,
   krb5,
   xfsprogs,
+  btrfs-progs,
   jemalloc,
   libcap,
   ntirpc,
@@ -77,6 +78,7 @@ stdenv.mkDerivation rec {
     acl
     krb5
     xfsprogs
+    btrfs-progs
     jemalloc
     dbus.lib
     libcap
