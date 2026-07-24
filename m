From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: drop
Date: Fri, 24 Jul 2026 08:26:22 +0000
Message-ID: <545128.rc3644011520@nixpkgs.nixlore.dev>
In-Reply-To: <545128.patch.3e3a8a802555@nixpkgs.nixlore.dev>
References: <545128@nixpkgs.nixlore.dev> <545128.patch.3e3a8a802555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545128#discussion_r3644011520
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -410,39 +410,13 @@ let
> [...]
>    # - latest 3.x non-LTS as preview/for development
>    #
>    # - other versions in between only when reasonable need is stated for some package
>    # - backport every security critical fix release e.g. 3.0.y -> 3.0.y+1 but no new version, e.g. 3.1 -> 3.2
>  
>    # If you do upgrade here, please update in pkgs/top-level/release.nix
> -  # the permitted insecure version to ensure it gets cached for our users
> -  # and backport this to stable release (at time of writing this 23.11).

I think this was one comment and not two, about updating `openssl_1_1`'s specific version in that `release.nix` file at `nixpkgsArgs`'s `config.permittedInsecurePackages`. Permitting it was removed in b0b4d2d06d44c971dd744d19d1b4edf1baab3658.
Please also remove the first line of the comment.
