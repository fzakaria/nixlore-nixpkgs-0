From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.4 -> 0.0.5
Date: Sat, 20 Dec 2025 23:54:04 +0000
Message-ID: <472829.rc2637443508@nixpkgs.nixlore.dev>
In-Reply-To: <472829.rc2637440955@nixpkgs.nixlore.dev>
References: <472829@nixpkgs.nixlore.dev> <472829.rc2637440955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472829#discussion_r2637443508
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -14,14 +14,14 @@
> [...]
> -  version = "0.0.4";
> +  version = "0.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "astral-sh";
>      repo = "ty";
> -    tag = finalAttrs.version;
> +    rev = "d37b7dbd96d5c7ba419191171e63e237109cf620";

Whoops, I had selected the commit before the release was made. Fixed, thanks for catching it.
