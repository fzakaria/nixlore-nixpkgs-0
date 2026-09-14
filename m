From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python audio deps from source
Date: Mon, 14 Sep 2026 12:16:09 +0000
Message-ID: <545786.rc4005011019@nixpkgs.nixlore.dev>
In-Reply-To: <545786.rc4004548148@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev> <545786.rc4004548148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786#discussion_r4005011019
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrnnoise/default.nix b/pkgs/development/python-modules/pyrnnoise/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      rnnoise/rnnoise_data-0a8755f8e2d834eff6a54714ecc7d75f9932e845df35f8b59bc52a7cfe6e8b37.tar.gz
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  build-system = [
> +    setuptools
> +    wheel

Removed wheel and switched the build command import to `setuptools.command.bdist_wheel`, package build is ok
