From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 16:14:32 +0000
Message-ID: <528484.rc3363907409@nixpkgs.nixlore.dev>
In-Reply-To: <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3363907409
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -143,54 +104,72 @@ stdenv.mkDerivation (
> [...]
> +        ;
> +
> +      fetcherVersion = 3;
> +      hash = "sha256-sllD+wtdoOJ0v9LXcQSBMFqDKl3lOkf/ntTFHpCEEMM=";
> +    };
>  
> -      runHook postConfigure
> +    # pnpmConfigHook expects `$pnpmWorkspaces` to be a space-separated string,

Sounds like a bug in pnpmConfigHook, can you create an issue and tag maintainers of it?
