From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sun, 08 Mar 2026 14:03:32 +0000
Message-ID: <493089.rc2901881580@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2900557954@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2900557954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2901881580
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +  six,
> +  synchronicity,
> +  toml,
> +  typer,
> +  types-toml,
> +  watchfiles,
> +}:
> +

Ok, thanks, added. I've converted to `finalAttrs` instead of `rec` just for consistency
