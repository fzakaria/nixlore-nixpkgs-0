From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Fri, 20 Nov 2026 21:33:48 +0000
Message-ID: <583646.rc4647983102@nixpkgs.nixlore.dev>
In-Reply-To: <583646.rc4644852144@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev> <583646.rc4644852144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646#discussion_r4647983102
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
> @@ -15,6 +18,22 @@ import ../versions.nix (
>        hash = emberPlusHash;
>      };
>  
> +    buildInputs = [
> +      gnumake

You're right, it builds without that part of the code as well. I'm not sure why I added it. Fixed in 9957c8a90ba050d774c0ab99010ad61db4ec95fb
