From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:44:31 +0000
Message-ID: <558890.rc3917489790@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917489790
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript_5/package.nix b/pkgs/by-name/ty/typescript_5/package.nix
> @@ -1,48 +1,94 @@
> [...]
> +        extraArgs = [ "--version=skip" ];
> +      })
> +    ];
>    };
>  
>    meta = {
> -    description = "Superset of JavaScript that compiles to clean JavaScript output";
> -    homepage = "https://www.typescriptlang.org/";

Do we need to change it from the current one?
