From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 08:18:08 +0000
Message-ID: <491081.rc3143199954@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc3143172332@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc3143172332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143199954
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    description = "Command line tools for Jaspr";
> +    longDescription = ''
> +      Command line tools for the Jaspr, a modern web framework for building websites in Dart. Supports SPAs, SSR and SSG.
> +    '';
> +    changelog = "https://pub.dev/packages/jaspr_cli/changelog#${
> +      lib.replaceString "." "" finalAttrs.version
> +    }";
> +    license = lib.licenses.mit;

That is a link to the release, not a changelog. In the changelog in the repo might get changed because it's not in the `jaspr_cli` but `jaspr`, changelog on the website might be moved but the one on the pub.dev is always expected to be there for every package.
