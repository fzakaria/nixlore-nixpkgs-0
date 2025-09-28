From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Sun, 28 Sep 2025 22:36:42 +0000
Message-ID: <446990.rc2386394490@nixpkgs.nixlore.dev>
In-Reply-To: <446990.patch.9e846ebd3a16@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.patch.9e846ebd3a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386394490
X-GitHub-Login: RossSmyth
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

What is this? Why not use the meta block?
