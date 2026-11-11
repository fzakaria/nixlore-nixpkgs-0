From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Wed, 11 Nov 2026 13:53:30 +0000
Message-ID: <586418.rc4538724032@nixpkgs.nixlore.dev>
In-Reply-To: <586418.rc4530946443@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev> <586418.rc4530946443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#discussion_r4538724032
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -10,7 +10,7 @@
>    stdenvNoCC,
>    testers,
>  }:
> -buildGoModule (finalAttrs: {
> +buildGo126Module (finalAttrs: {

Done :)
