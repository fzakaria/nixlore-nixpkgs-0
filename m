From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Tue, 30 Sep 2025 09:00:44 +0000
Message-ID: <445176.rc2390424337@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2390424337
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -34,33 +39,54 @@ in
> [...]
> +      default = { };
> +      example = {
> +        WEBHOOK_URL = "https://n8n.example.com/";
> +        N8N_PORT = "5678";
> +      };
> +      description = ''
> +        Environment variables to pass to the n8n service.
> +        See <https://docs.n8n.io/hosting/environment-variables/> for available options.

The current link redirects me to https://docs.n8n.io/hosting/
```suggestion
        See <https://docs.n8n.io/hosting/configuration/environment-variables/> for available options.
```
