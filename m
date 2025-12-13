From: "haennetz" <johannes.kress@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudlog: add myself as maintainer
Date: Sat, 13 Dec 2025 15:20:00 +0000
Message-ID: <470457.patch.e0ea8265d82a@nixpkgs.nixlore.dev>
In-Reply-To: <470457@nixpkgs.nixlore.dev>
References: <470457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470457/commits/e0ea8265d82a8b542fb6b3f215ceef262a90988a
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/cloudlog.nix | 1 +
 nixos/tests/collectd.nix                     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
index 627c89b36768..bafe5420d7f7 100644
--- a/nixos/modules/services/web-apps/cloudlog.nix
+++ b/nixos/modules/services/web-apps/cloudlog.nix
@@ -518,4 +518,5 @@ in
       group = config.services.nginx.group;
     };
   };
+  meta.maintainers = pkgs.cloudlog.meta.maintainers;
 }
diff --git a/nixos/tests/collectd.nix b/nixos/tests/collectd.nix
index 7f99bff111e5..6f05ff280526 100644
--- a/nixos/tests/collectd.nix
+++ b/nixos/tests/collectd.nix
@@ -1,7 +1,7 @@
 { pkgs, ... }:
 {
   name = "collectd";
-  meta = { };
+  meta.maintainers = pkgs.cloudlog.meta.maintainers;
 
   nodes.machine =
     { pkgs, lib, ... }:
