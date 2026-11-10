From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Tue, 10 Nov 2026 21:48:12 +0000
Message-ID: <586418.rc4530946443@nixpkgs.nixlore.dev>
In-Reply-To: <586418.patch.d90390cc12fa@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev> <586418.patch.d90390cc12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#discussion_r4530946443
X-GitHub-Login: GraysonTinker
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

If possible, could you leave a comment linking to an upstream issue/PR for ease of unpinning later?
