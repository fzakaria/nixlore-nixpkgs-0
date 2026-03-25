From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Marry `meta.broken` with `meta.problems`
Date: Wed, 25 Mar 2026 14:04:18 +0000
Message-ID: <494416.rc2988470049@nixpkgs.nixlore.dev>
In-Reply-To: <494416.patch.48422decc45a@nixpkgs.nixlore.dev>
References: <494416@nixpkgs.nixlore.dev> <494416.patch.48422decc45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494416#discussion_r2988470049
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -41,11 +41,11 @@ There are several ways to try compiling a package which has been marked as broke
> [...]
> +-   For permanently allowing broken packages with a specific name to be built, you may add a corresponding `problems.handlers` to your user's configuration file, for example:
>  
>      ```nix
>      {
> -      allowBrokenPredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [ "hello" ];
> +      problems.handlers.hello.broken = "warn"; # or "ignore"
>      }
>      ```

This code block doesn't match the description above.
