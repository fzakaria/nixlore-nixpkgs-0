From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 21:00:49 +0000
Message-ID: <548689.rc3716148301@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3701790133@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3701790133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716148301
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -72,177 +17,262 @@ in
> [...]
> +            static-source.enable = lib.mkOption {
> +              type = lib.types.bool;
> +              default = cfg.staticLocation != null;
> +              defaultText = lib.literalExpression "config.geoclue2.staticLocation != null";
> +              description = ''
> +                Enable the static source.  If you make use of this source, you
> +                probably should disable other location sources so they won't
> +                override the configured static location.

Keep the previous default `false`.
