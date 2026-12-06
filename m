From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxypin: 1.2.6 -> 1.4.0
Date: Sun, 06 Dec 2026 13:19:55 +0000
Message-ID: <587045.rc4816936678@nixpkgs.nixlore.dev>
In-Reply-To: <587045.patch.86ef2d7c3ffe@nixpkgs.nixlore.dev>
References: <587045@nixpkgs.nixlore.dev> <587045.patch.86ef2d7c3ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587045#discussion_r4816936678
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
> @@ -1,25 +1,26 @@
> [...]
>    nix-update,
>    yq-go,
>  }:
>  
>  let
> -  version = "1.2.6";
> +  version = "1.4.0";
>  in

why are we 'let' binding this? 

please use the `finalAttrs` pattern :)
