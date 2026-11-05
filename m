From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zabbix{60,70,74,80}.agent2: Remove aanderse from maintaners
Date: Thu, 05 Nov 2026 14:49:27 +0000
Message-ID: <583646.patch.96de48dda77f@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646/commits/96de48dda77fc29014f9bde398a26fcbc9f75a0d
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent2.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index 277379ce5729..a25274db7996 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -84,7 +84,6 @@ import ./versions.nix (
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
-        aanderse
         bstanderline
       ];
       platforms = lib.platforms.unix;
