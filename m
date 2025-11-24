From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.iterfzf: limit to linux
Date: Mon, 24 Nov 2025 13:22:59 +0000
Message-ID: <464250.rc2556279654@nixpkgs.nixlore.dev>
In-Reply-To: <464250.patch.80d3a31d031a@nixpkgs.nixlore.dev>
References: <464250@nixpkgs.nixlore.dev> <464250.patch.80d3a31d031a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464250#discussion_r2556279654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -56,9 +53,9 @@ buildPythonPackage rec {
> [...]
>      description = "Pythonic interface to fzf, a CLI fuzzy finder";
>      homepage = "https://github.com/dahlia/iterfzf";
> -    changelog = "https://github.com/dahlia/iterfzf/releases/tag/${version}";
> +    changelog = "https://github.com/dahlia/iterfzf/releases/tag/${src.tag}";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ fab ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.linux;

Might elaborate reason?
