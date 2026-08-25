From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Tue, 25 Aug 2026 20:26:54 +0000
Message-ID: <555729.rc3857037068@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#discussion_r3857037068
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -139,20 +140,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          substitutions = [
> +            "--replace-fail"
> +            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
> +            yarn-berry.lockfileVersion
> +          ];
> +        })
> +      }
> +    '';

not going to be needed if https://github.com/NixOS/nixpkgs/pull/555896 gets merged first
