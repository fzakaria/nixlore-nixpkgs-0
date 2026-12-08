From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufoai: 2.4 -> 2.5-unstable-2020-12-24, darwin support, adopt
Date: Tue, 08 Dec 2026 18:38:49 +0000
Message-ID: <594366.rc4845790466@nixpkgs.nixlore.dev>
In-Reply-To: <594366.rc4845553523@nixpkgs.nixlore.dev>
References: <594366@nixpkgs.nixlore.dev> <594366.rc4845553523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594366#discussion_r4845790466
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufoai/package.nix b/pkgs/by-name/uf/ufoai/package.nix
> @@ -1,80 +1,171 @@
> [...]
> +        "Game"
> +        "StrategyGame"
> +      ];
> +    })
>    ];
>  
>    meta = {
>      homepage = "http://ufoai.org";

Good catch, thanks! Done.
