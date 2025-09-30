From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Tue, 30 Sep 2025 20:11:21 +0000
Message-ID: <445176.rc2392721055@nixpkgs.nixlore.dev>
In-Reply-To: <445176.rc2390499072@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.rc2390499072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2392721055
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -25,6 +25,11 @@ in
>        description = ''
>          Configuration for n8n, see <https://docs.n8n.io/hosting/environment-variables/configuration-methods/>
>          for supported values.
> +
> +        ::: {.warning}
> +        Since n8n 1.70.0, the configuration file is deprecated.
> +        Use `services.n8n.environment` instead.
> +        :::

Oups, I forgot to add the deprecation warnings indeed, my bad.
