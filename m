From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zabbix74: 7.4.5 -> 7.4.6
Date: Tue, 30 Dec 2025 03:33:12 +0000
Message-ID: <475213.patch.f182cf555a2e@nixpkgs.nixlore.dev>
In-Reply-To: <475213@nixpkgs.nixlore.dev>
References: <475213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475213/commits/f182cf555a2e753467d3aa4efd3cca1df00dc42d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62fe2cff0a7e95c09238c90089ea3756d3c447b0)
---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index c28e623475e6..f8a9d9bc2acb 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,7 +1,7 @@
 generic: {
   v74 = generic {
-    version = "7.4.5";
-    hash = "sha256-Pq5LxxL1MLLfZiTLoDziPimyoRrvrAttTCemTUJf38g=";
+    version = "7.4.6";
+    hash = "sha256-zMGw1psEFzsOeu7KlHi7b11JmccdTtUPgXNRvwEaaYs=";
   };
   v72 = generic {
     version = "7.2.15";
