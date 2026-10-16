From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: bring isabelle-linter in-sync with nixpkgs' isabelle and add tests
Date: Fri, 16 Oct 2026 06:57:07 +0000
Message-ID: <574437.rc4291742219@nixpkgs.nixlore.dev>
In-Reply-To: <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
References: <574437@nixpkgs.nixlore.dev> <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574437#discussion_r4291742219
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
> @@ -7,15 +7,21 @@
> [...]
> +  version = "2025-2-1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "isabelle-prover";
>      repo = "isabelle-linter";
> -    rev = "Isabelle2025-1-v1.0.0";
> -    hash = "sha256-4J1lEvBNlfZudEEqsU3zOUewKSC4xZ3HTZGwgJCf9kc=";
> +    rev = "Isabelle${isabelle.version}-v1.0.0";

This should also likely be changed in line with what's above.
