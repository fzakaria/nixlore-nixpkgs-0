From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Mon, 29 Sep 2025 06:00:00 +0000
Message-ID: <446990.rc2386790985@nixpkgs.nixlore.dev>
In-Reply-To: <446990.rc2386394490@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.rc2386394490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386790985
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -86,43 +132,23 @@ let
> [...]
> +      meta = meta // {
> +        mainProgram = args.binaryName;
> +      };
> +    }
> +  )
> +)
> +// {
> +  supportedSystems = builtins.attrNames variants;

I forgot to remove this. Ignore this
