From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Tue, 11 Nov 2025 22:12:38 +0000
Message-ID: <459211.rc2515976248@nixpkgs.nixlore.dev>
In-Reply-To: <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2515976248
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -53,23 +60,44 @@ buildGoModule rec {
> [...]
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
>        developer-guy
>        jk
>      ];
> -    platforms = lib.platforms.linux;
> +
> +    # Background for this clarification: https://github.com/NixOS/nixpkgs/pull/354002/files#r2021031543

Thanks for including this.
That link doesn't seem to open the related comment, this one might be better.


```suggestion
    # Background for this clarification: https://github.com/NixOS/nixpkgs/pull/354002#discussion_r2021031543
```
