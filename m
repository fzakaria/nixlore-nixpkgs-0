From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zandronum-alpha, zandronum-alpha-server: drop
Date: Thu, 23 Oct 2025 12:27:37 +0000
Message-ID: <453640.rc2454958005@nixpkgs.nixlore.dev>
In-Reply-To: <453640.patch.932c796fa263@nixpkgs.nixlore.dev>
References: <453640@nixpkgs.nixlore.dev> <453640.patch.932c796fa263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453640#discussion_r2454958005
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2862,6 +2862,8 @@ mapAliases {
>    z3_4_8 = throw "'z3_4_8' has been removed in favour of the latest version. Use 'z3'."; # Added 2025-05-18
>    zabbix50 = throw "'zabbix50' has been removed, it would have reached its End of Life a few days after the release of NixOS 25.05. Consider upgrading to 'zabbix60' or 'zabbix70'."; # Added 2025-04-22
>    zabbix64 = throw "'zabbix64' has been removed because it reached its End of Life. Consider upgrading to 'zabbix70'."; # Added 2025-04-22
> +  zandronum-alpha = throw "'zandronum-alpha' has been removed as stable version caught up to it and is broken"; # Added 2025-10-19
> +  zandronum-alpha-server = throw "'zandronum-alpha-server' has been removed as stable version caught up to it and is broken"; # Added 2025-10-19

Uhm, this reads like the stable version is broken? Do you mean this?


```suggestion
  zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
  zandronum-alpha-server = throw "'zandronum-alpha-server' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
```
