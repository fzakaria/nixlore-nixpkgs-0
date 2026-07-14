From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: set pname and version
Date: Tue, 14 Jul 2026 13:45:08 +0000
Message-ID: <529112.rc3579495533@nixpkgs.nixlore.dev>
In-Reply-To: <529112.patch.54d51ba9a1f6@nixpkgs.nixlore.dev>
References: <529112@nixpkgs.nixlore.dev> <529112.patch.54d51ba9a1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529112#discussion_r3579495533
X-GitHub-Login: Erethon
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

I believe `lib.trivial.release` is what people use now for "internal" packages in nixpkgs.
