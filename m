From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.26 -> 0.11.27
Date: Wed, 05 Nov 2025 23:26:20 +0000
Message-ID: <458865.rc2496508420@nixpkgs.nixlore.dev>
In-Reply-To: <458865.patch.d487c96354c5@nixpkgs.nixlore.dev>
References: <458865@nixpkgs.nixlore.dev> <458865.patch.d487c96354c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458865#discussion_r2496508420
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -79,7 +79,7 @@ buildPythonPackage rec {
>      mock
>      optax
>      portpicker
> -    pytest-xdist
> +    # pytest-xdist

is it worth removing this ? and remove it from args ?
