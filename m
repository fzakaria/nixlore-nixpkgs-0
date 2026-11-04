From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix.agent2: enable structuredAttrs
Date: Wed, 04 Nov 2026 17:26:32 +0000
Message-ID: <583250.patch.f6591f9b53fe@nixpkgs.nixlore.dev>
In-Reply-To: <583250@nixpkgs.nixlore.dev>
References: <583250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583250/commits/f6591f9b53fee0cbefaef78b18ded89f77b8762b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index c6bd5ba7af18..c67549bfa38d 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -20,6 +20,8 @@ import ./versions.nix (
     pname = "zabbix-agent2";
     inherit version;
 
+    __structuredAttrs = true;
+
     src = fetchurl {
       url = "https://cdn.zabbix.com/zabbix/sources/stable/${lib.versions.majorMinor version}/zabbix-${version}.tar.gz";
       inherit hash;
