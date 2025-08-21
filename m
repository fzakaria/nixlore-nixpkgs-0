From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: 0.15.2 -> 0.16.0
Date: Thu, 21 Aug 2025 18:41:52 +0000
Message-ID: <434881.rc2291860509@nixpkgs.nixlore.dev>
In-Reply-To: <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
References: <434881@nixpkgs.nixlore.dev> <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434881#discussion_r2291860509
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -549,6 +560,23 @@ in
>                add_header Cache-Control "public";
>              '';
>            };
> +          "/locales/" = {
> +            root = cfg.package.web;
> +            extraCofnig = ''

`extraConfig`
