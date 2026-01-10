From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyphen: Add more languages
Date: Sat, 10 Jan 2026 00:29:17 +0000
Message-ID: <433492.rc2678007551@nixpkgs.nixlore.dev>
In-Reply-To: <433492.rc2675290386@nixpkgs.nixlore.dev>
References: <433492@nixpkgs.nixlore.dev> <433492.rc2675290386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433492#discussion_r2678007551
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -76,6 +77,53 @@ rec {
> [...]
>    # for the sources and to find the names of the README files
>  
> +  all = symlinkJoin {
> +    name = "hyphen-all";
> +    paths = [
> +      af_ZA
> +      be_BY
> +      bg_BG

I will check, but this needs some attention because of the inherited doubling (there is always af-za and af_ZA, be-by and be_BY, etc.). But it might be possible to automate this as well.
