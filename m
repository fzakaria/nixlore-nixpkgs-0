From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 12:06:17 +0000
Message-ID: <531887.rc3442347432@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3441060118@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3441060118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3442347432
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +  writeText,
> +  prod ? true,
> +  env ? {
> +    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
> +    # https://github.com/stalwartlabs/webui/blob/main/.env.development
> +    VITE_API_BASE_URL = "";
> +    VITE_OAUTH_CLIENT_ID = "stalwart-webui";
> +  },

> Can't we just set the environment variables in the shell before calling npm build

Yes, we can. Like here for example: https://github.com/NixOS/nixpkgs/blob/8e436db702744c6464222cf5ebc34c4507694b8c/pkgs/by-name/fo/folo/package.nix#L45-L66
