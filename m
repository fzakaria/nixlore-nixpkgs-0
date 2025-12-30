From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lander: init at 0-unstable-2022-08-20
Date: Tue, 30 Dec 2025 16:12:23 +0000
Message-ID: <446676.rc2653325637@nixpkgs.nixlore.dev>
In-Reply-To: <446676.rc2651994269@nixpkgs.nixlore.dev>
References: <446676@nixpkgs.nixlore.dev> <446676.rc2651994269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446676#discussion_r2653325637
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lander/package.nix b/pkgs/by-name/la/lander/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Classic curses-based lunar lander arcade game";
> +    homepage = "https://github.com/staceycampbell/lander";
> +    license = lib.licenses.gpl2Only;
> +    mainProgram = "lander";
> +    platforms = lib.platforms.unix;
> +  };

it is

[pkgs/README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
> - meta.maintainers must be set for new packages.

[pkgs/README.md#new-packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)
> - Maintainers must be set. This can be the package submitter or a community member that accepts taking up maintainership of the package.
