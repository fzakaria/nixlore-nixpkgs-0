From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Wed, 11 Feb 2026 08:06:08 +0000
Message-ID: <488386.rc2791920628@nixpkgs.nixlore.dev>
In-Reply-To: <488386.rc2786459524@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.rc2786459524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2791920628
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  wheel,
> +
> +  cython,
> +  hidapi,
> +  pyserial,
> +}:
> +
> +buildPythonPackage {

It's ok you can just drop what you did for `finalAttrs`. Once you reverse the change i'll request a commiter's review. Also can you do https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2782839164
@prophetofxenu
