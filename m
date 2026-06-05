From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 17:59:12 +0000
Message-ID: <528484.rc3364465178@nixpkgs.nixlore.dev>
In-Reply-To: <528484.rc3363907409@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.rc3363907409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3364465178
X-GitHub-Login: limwa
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

I've skipped the issue step and opened a fix for it: https://github.com/NixOS/nixpkgs/pull/528517
