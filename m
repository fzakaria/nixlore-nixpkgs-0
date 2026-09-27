From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix{60,70,74}.plugins.{ember-plus,mongodb,mssql,postgresql}: Init
Date: Sun, 27 Sep 2026 12:24:08 +0000
Message-ID: <567440.rc4115322205@nixpkgs.nixlore.dev>
In-Reply-To: <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
References: <567440@nixpkgs.nixlore.dev> <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567440#discussion_r4115322205
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
> @@ -19,7 +19,7 @@ import ../versions.nix (
>  
>      meta = {
>        description = "Zabbix agent2 plugin for monitoring Ember Plus";
> -      mainProgram = "";
> +      mainProgram = "ember-plus";
>        homepage = "https://www.zabbix.com/documentation/current/en/manual/appendix/config/zabbix_agent2_plugins/ember_plus_plugin";

This commit (5b34e948ae61b0aa815b7769ee2174566df3bd04) should be merged and not be a separate entry
