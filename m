From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml11: 3.7.1 -> 4.4.0
Date: Sat, 13 Sep 2025 22:14:59 +0000
Message-ID: <442682.rc2346984682@nixpkgs.nixlore.dev>
In-Reply-To: <442682.rc2346901048@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev> <442682.rc2346901048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682#discussion_r2346984682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -7,18 +7,23 @@
> [...]
>    pname = "toml11";
> -  version = "3.7.1";
> +  version = "4.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "ToruNiina";
>      repo = "toml11";
>      rev = "v${finalAttrs.version}";

The only situation where it makes a difference is if there's a branch of the same name. But it's just good practice to use `tag` I think. Anyway, this was only a suggested change and nothing required.
