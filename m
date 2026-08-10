From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Mon, 10 Aug 2026 06:56:16 +0000
Message-ID: <512297.rc3747262278@nixpkgs.nixlore.dev>
In-Reply-To: <512297.rc3744525687@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev> <512297.rc3744525687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#discussion_r3747262278
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret2.nix b/nixos/modules/services/networking/zapret2.nix
> @@ -0,0 +1,560 @@
> [...]
> +              strict match (by default all subdomains are matched).
> +
> +              If set to null (the default) or an empty list, no exclude list is
> +              set, meaning no hostnames are excluded from the DPI bypass.
> +            '';
> +          };
> +
> +          auto = {

I feel like it's not immediately obvious _what_ is done "automatically" here. Maybe `autodetect`?
