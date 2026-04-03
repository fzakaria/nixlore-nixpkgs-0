From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nono: 0.5.0 -> 0.23.0
Date: Fri, 03 Apr 2026 22:22:52 +0000
Message-ID: <503601.rc3034603240@nixpkgs.nixlore.dev>
In-Reply-To: <503601@nixpkgs.nixlore.dev>
References: <503601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503601#discussion_r3034603240
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -10,16 +10,16 @@
> [...]
>      repo = "nono";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-32PiM84dwZ3dPIAIak1DL3iencguXCzehFCDsulDyhI=";
> +    hash = "sha256-m88lr8nt6mgu0RrV5n66Rth9ja4Z9laut74lbXf6RJY=";
>    };
>  
> -  cargoHash = "sha256-nE0vVBThXnqo8VnFCkOyqhpZZ40MIkXSqUoJUZcDVhE=";
> +  cargoHash = "sha256-l87Pn6zVZ8ZRPp6m7Aet5uc+5aVjKVbQsHvtaEuTTD8==";

cargoHash has a trailing slash ('==' instead of '=')
Seems like typo
