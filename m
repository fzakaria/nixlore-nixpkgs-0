From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nuspell: move to by-name, add withDict wrapper, finalAttrs
Date: Wed, 10 Sep 2025 16:26:38 +0000
Message-ID: <438731.rc2337284498@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731#discussion_r2337284498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuspell/wrapper.nix b/pkgs/by-name/nu/nuspell/wrapper.nix
> @@ -0,0 +1,38 @@
> [...]
> +        homepage
> +        changelog
> +        license
> +        maintainers
> +        mainProgram
> +        platforms
> +        ;
> +    };

```suggestion
    inherit (nuspell) meta;
```
