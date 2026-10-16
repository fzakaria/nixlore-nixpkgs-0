From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: remove maintainer benaryorg
Date: Fri, 16 Oct 2026 16:44:56 +0000
Message-ID: <574904.patch.e6d92843e53c@nixpkgs.nixlore.dev>
In-Reply-To: <574904@nixpkgs.nixlore.dev>
References: <574904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574904/commits/e6d92843e53c194d3b099c8ede9270b0d51bb16c
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/ceph-multi-node-bluestore.nix | 1 -
 pkgs/by-name/ce/ceph/meta.nix             | 1 -
 2 files changed, 2 deletions(-)

diff --git a/nixos/tests/ceph-multi-node-bluestore.nix b/nixos/tests/ceph-multi-node-bluestore.nix
index 9f61df41ee35..ddbd7b0e17c7 100644
--- a/nixos/tests/ceph-multi-node-bluestore.nix
+++ b/nixos/tests/ceph-multi-node-bluestore.nix
@@ -682,7 +682,6 @@ in
   meta = {
     maintainers = with lib.maintainers; [
       nh2
-      benaryorg
     ];
   };
 
diff --git a/pkgs/by-name/ce/ceph/meta.nix b/pkgs/by-name/ce/ceph/meta.nix
index 1fc76a36d0a1..eb0203e0cec8 100644
--- a/pkgs/by-name/ce/ceph/meta.nix
+++ b/pkgs/by-name/ce/ceph/meta.nix
@@ -15,7 +15,6 @@ description: {
     johanot
     krav
     nh2
-    benaryorg
   ];
   platforms = [
     "x86_64-linux"
