From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: allow `true` for boolean args along w/ `"true"`
Date: Sun, 07 Jun 2026 19:53:34 +0000
Message-ID: <529187.rc3369984989@nixpkgs.nixlore.dev>
In-Reply-To: <529187.rc3369860031@nixpkgs.nixlore.dev>
References: <529187@nixpkgs.nixlore.dev> <529187.rc3369860031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529187#discussion_r3369984989
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -206,18 +206,18 @@ let
> [...]
> +        --arg skip-prompt true
>  
> -    to skip prompt:
> +    You can also make the updater automatically commit on your behalf from updateScripts
> +    that support it by adding
>  
> -        --argstr skip-prompt true
> +        --arg commit true

I'm not really sure why I did, tbh. Switched back.
