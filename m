From: =?utf-8?b?UmFwaGHDq2wgQy4=?= <raphcatarino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gitwatch: add zareix as maintainers
Date: Mon, 13 Oct 2025 14:16:43 +0000
Message-ID: <451681.patch.024fd0a28ca7@nixpkgs.nixlore.dev>
In-Reply-To: <451681@nixpkgs.nixlore.dev>
References: <451681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451681/commits/024fd0a28ca715f1d52296d0ff54ae0050f72579
X-GitHub-Login: Zareix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 6 ++++++
 nixos/modules/services/monitoring/gitwatch.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 913ad6e09d50..7d4a1231b5e9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28817,6 +28817,12 @@
     githubId = 450885;
     name = "Francesco Zanini";
   };
+  zareix = {
+    email = "contact@raphael-catarino.fr";
+    github = "zareix";
+    githubId = 29818713;
+    name = "Raphaël Catarino";
+  };
   zarelit = {
     email = "david@zarel.net";
     github = "zarelit";
diff --git a/nixos/modules/services/monitoring/gitwatch.nix b/nixos/modules/services/monitoring/gitwatch.nix
index 7ec5f40a7f36..3cb493378ffe 100644
--- a/nixos/modules/services/monitoring/gitwatch.nix
+++ b/nixos/modules/services/monitoring/gitwatch.nix
@@ -100,5 +100,8 @@ in
       });
   };
   config.systemd.services = mapAttrs' mkSystemdService config.services.gitwatch;
-  meta.maintainers = with maintainers; [ shved ];
+  meta.maintainers = with maintainers; [
+    shved
+    zareix
+  ];
 }
