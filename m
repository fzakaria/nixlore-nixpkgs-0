From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Wed, 10 Dec 2025 00:49:29 +0000
Message-ID: <469008.rc2604817794@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2604817794
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ygege.nix b/nixos/modules/services/web-apps/ygege.nix
> @@ -0,0 +1,110 @@
> [...]
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = ''
> +        Environment file for specifying additional settings such as secrets.
> +
> +        See [Ygege documentation] for all available options.
> +
> +        [Ygege documentation]: https://github.com/UwUDev/ygege/blob/develop/docs/docker-guide.md#alternative-environment-variables

Link seems to be dead?
