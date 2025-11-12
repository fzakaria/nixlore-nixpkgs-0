From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] etcd: etcd_3_5 -> etcd_3_6
Date: Wed, 12 Nov 2025 13:50:48 +0000
Message-ID: <460930.patch.106915d18fcd@nixpkgs.nixlore.dev>
In-Reply-To: <460930@nixpkgs.nixlore.dev>
References: <460930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460930/commits/106915d18fcddf2d21ee86221b0b61f0e498d201
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migration notes: https://etcd.io/docs/v3.6/upgrades/upgrade_3_6/
---
 pkgs/by-name/et/etcd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etcd/package.nix b/pkgs/by-name/et/etcd/package.nix
index 1d70cbf0fd3b..895d961b7642 100644
--- a/pkgs/by-name/et/etcd/package.nix
+++ b/pkgs/by-name/et/etcd/package.nix
@@ -1,3 +1,3 @@
-{ etcd_3_5 }:
+{ etcd_3_6 }:
 
-etcd_3_5
+etcd_3_6
