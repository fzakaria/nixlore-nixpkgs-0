From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 20:25:06 +0000
Message-ID: <470575.rc2702699980@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702146914@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702146914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702699980
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +            argument = ''"#005577"'';
> +          }
> +          {
> +            flag = "-sf";
> +            argument = ''"#eeeeee"'';
> +          }
> +        ];
> +        example = ''

Check the nixpkgs commit conventions:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions

But TLDR, `git commit --amend` and `git push --force` usually works.
