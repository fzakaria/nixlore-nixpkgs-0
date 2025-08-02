From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etcd_3_4: remove offline from maintainers for inactivity
Date: Sat, 02 Aug 2025 17:10:54 +0000
Message-ID: <430420.patch.4201d698d30f@nixpkgs.nixlore.dev>
In-Reply-To: <430420@nixpkgs.nixlore.dev>
References: <430420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430420/commits/4201d698d30f58cd4051bfce11f17db5309bf7fc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3_4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/etcd/3_4/default.nix b/pkgs/servers/etcd/3_4/default.nix
index a3fe8a2e6d65..aa2e14127c0d 100644
--- a/pkgs/servers/etcd/3_4/default.nix
+++ b/pkgs/servers/etcd/3_4/default.nix
@@ -41,6 +41,6 @@ buildGoModule rec {
     downloadPage = "https://github.com/etcd-io/etcd/";
     license = lib.licenses.asl20;
     homepage = "https://etcd.io/";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
