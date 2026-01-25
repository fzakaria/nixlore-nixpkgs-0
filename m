From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing pure builtins in lib
Date: Sun, 25 Jan 2026 00:12:39 +0000
Message-ID: <483020.rc2724723381@nixpkgs.nixlore.dev>
In-Reply-To: <483020.patch.7b16ea8b4e37@nixpkgs.nixlore.dev>
References: <483020@nixpkgs.nixlore.dev> <483020.patch.7b16ea8b4e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483020#discussion_r2724723381
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flakes.nix b/lib/flakes.nix
> @@ -0,0 +1,12 @@
> [...]
> +{
> +
> +  inherit (builtins)
> +    parseFlakeRef
> +    flakeRefToString
> +    ;
> +
> +}

IMO this gets at the tension of `lib` being the Nix language standard library vs `lib` being the nixpkgs standard library (where this stuff shouldn't be used).

I hope @infinisil can do his plan to split out the `lib` into its own repo, which would clarify this a bit.
