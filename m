From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: add riscv64-linux support
Date: Tue, 13 Oct 2026 06:58:22 +0000
Message-ID: <572830.rc4255629828@nixpkgs.nixlore.dev>
In-Reply-To: <572830.patch.624c28e65b81@nixpkgs.nixlore.dev>
References: <572830@nixpkgs.nixlore.dev> <572830.patch.624c28e65b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572830#discussion_r4255629828
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -131,11 +133,7 @@ buildGoModule (
> [...]
>          DrakeTDL
>        ];
> -      platforms = [
> -        "x86_64-linux"
> -        "aarch64-linux"
> -        "aarch64-darwin"
> -      ];
> +      platforms = lib.platforms.linux;

```suggestion
      platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
