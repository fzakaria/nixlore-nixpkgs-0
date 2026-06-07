From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.thunderbird_labels: 1.6.0 -> 1.6.2
Date: Sun, 07 Jun 2026 14:47:51 +0000
Message-ID: <529158.patch.5606fbfaa05e@nixpkgs.nixlore.dev>
In-Reply-To: <529158@nixpkgs.nixlore.dev>
References: <529158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529158/commits/5606fbfaa05ee8ba455f2727171475af28a20271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
index f2087056488d..38afc81c36b0 100644
--- a/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
+++ b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
@@ -2,10 +2,10 @@
 
 roundcubePlugin rec {
   pname = "thunderbird_labels";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchzip {
     url = "https://github.com/mike-kfed/roundcube-thunderbird_labels/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "09hh3d0n12b8ywkazh8kj3xgn128k35hyjhpa98c883b6b9y8kif";
+    hash = "sha256-i06kfA9oxRX+tICTPWBobOyHedqbjBb4JLBmC9ruBmM=";
   };
 }
