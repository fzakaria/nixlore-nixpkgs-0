From: "0xSA7" <0xSA7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: set pname and version
Date: Fri, 17 Jul 2026 12:49:30 +0000
Message-ID: <529112.rc3603255860@nixpkgs.nixlore.dev>
In-Reply-To: <529112.rc3579495533@nixpkgs.nixlore.dev>
References: <529112@nixpkgs.nixlore.dev> <529112.rc3579495533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529112#discussion_r3603255860
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -38,7 +38,8 @@ let
>  
>  in
>  symlinkJoin {
> -  name = "wordlists";
> +  pname = "wordlists";
> +  version = "1.0.0";

you are alright this pr was old before i know i'll force push an update rn
