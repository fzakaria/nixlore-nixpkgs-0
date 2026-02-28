From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sat, 28 Feb 2026 08:04:40 +0000
Message-ID: <478074.rc2867209243@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2867098717@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2867098717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2867209243
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fints/4.nix b/pkgs/development/python-modules/fints/4.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/raphaelm/python-fints/";
> +    description = "Pure-python FinTS (formerly known as HBCI) implementation";
> +    license = lib.licenses.lgpl3Only;
> +    maintainers = with lib.maintainers; [
> +      dotlambda
> +    ];

https://github.com/NixOS/nixpkgs/compare/4d21579e0ac6e003b60803cd59f3b3e713eb5115..b6759cb075e728884d3c89328ea65b7912696ec0
