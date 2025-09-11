From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nota: 1.0 -> 1.0-unstable-2023-03-01
Date: Thu, 11 Sep 2025 17:38:39 +0000
Message-ID: <440815.rc2341891115@nixpkgs.nixlore.dev>
In-Reply-To: <440815.rc2341015199@nixpkgs.nixlore.dev>
References: <440815@nixpkgs.nixlore.dev> <440815.rc2341015199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440815#discussion_r2341891115
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nota/package.nix b/pkgs/by-name/no/nota/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pouyakary";
> +    repo = "Nota";
> +    rev = "3548b864e5aa30ffbf1704a79dbb3bd3aab813be";
> +    hash = "sha256-96T9uxUEV22/vn6aoInG1UPXbzlDHswOSkywkdwsMeY=";
> +  };
> +
> +  sourceRoot = "source/source";

Thank you for the review. I have made the change.
