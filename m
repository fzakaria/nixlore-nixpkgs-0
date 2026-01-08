From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.83.0 -> 7.84.0
Date: Thu, 08 Jan 2026 21:30:03 +0000
Message-ID: <478187.rc2673971546@nixpkgs.nixlore.dev>
In-Reply-To: <478187.patch.c6c720452bb1@nixpkgs.nixlore.dev>
References: <478187@nixpkgs.nixlore.dev> <478187.patch.c6c720452bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478187#discussion_r2673971546
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -54,13 +54,13 @@ let
> [...]
> +  version = "7.84.0";
>  
>    src = fetchFromGitHub {
>      owner = "signalapp";
>      repo = "Signal-Desktop";
>      tag = "v${version}";
> -    hash = "sha256-r1RB6vtG2mdRJifaKNrmQvxJxXOqkpHoWivvPPpesow=";
> +    hash = "sha256-Ay4mMurnEDNoFkEhxPn4SWBhrkNg94+AGFMrNA0mTcE=";

The hash has changed due to https://github.com/NixOS/nixpkgs/pull/477277


```suggestion
    hash = "sha256-c76Z+AJCGBXpHPejtZaA2RJpEMy+sd2xvjx+epC1Eqw=";
```
