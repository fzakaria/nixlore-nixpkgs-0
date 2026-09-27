From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix{60,70,74}.plugins.{ember-plus,mongodb,mssql,postgresql}: Init
Date: Sun, 27 Sep 2026 12:12:08 +0000
Message-ID: <567440.rc4115283263@nixpkgs.nixlore.dev>
In-Reply-To: <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
References: <567440@nixpkgs.nixlore.dev> <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567440#discussion_r4115283263
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
> @@ -1,30 +0,0 @@
> -{
> -  lib,

When removing this package, please add an eval warning about moving the package (not just in the release notes)
