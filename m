From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/etcd: add missing maintainers reference for NixOS module
Date: Sat, 07 Mar 2026 18:08:46 +0000
Message-ID: <497656.patch.5a650db9ffcc@nixpkgs.nixlore.dev>
In-Reply-To: <497656@nixpkgs.nixlore.dev>
References: <497656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497656/commits/5a650db9ffccbd6648befff290c32daae6c85375
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/etcd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/databases/etcd.nix b/nixos/modules/services/databases/etcd.nix
index b0b7ca5516fa..821edfc6ae59 100644
--- a/nixos/modules/services/databases/etcd.nix
+++ b/nixos/modules/services/databases/etcd.nix
@@ -243,4 +243,7 @@ in
     };
     users.groups.etcd = { };
   };
+
+  meta.maintainers = pkgs.etcd.meta.maintainers;
+
 }
