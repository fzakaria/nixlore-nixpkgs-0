From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 21:02:13 +0000
Message-ID: <548689.rc3716156524@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3706750843@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3706750843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716156524
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,324 @@
> [...]
> +            allowed = true;
> +            system = false;
> +          };
> +          "lipstick" = {
> +            allowed = true;
> +            system = false;
> +          };
> +        };

Keep the previous empty attrset default, lets keep setting it in `config` with `lib.mkDefault` this time. Could also set `defaultText` to have documentation about the default firefox and epiphany values
