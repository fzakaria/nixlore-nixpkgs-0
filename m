From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:25:04 +0000
Message-ID: <502210.rc2973307857@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973307857
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
> @@ -0,0 +1,213 @@
> [...]
> +              ]}
> +          '';
> +      process.argv = [
> +        (lib.getExe cfg.finalPackage)
> +      ];
> +    }
> +    # TODO
> +    # deplyoment targets

This service need not care about all possible deployment targets, only that nixos works.

I am just checking how many ways I can deploy this as of now.
