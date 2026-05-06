From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Wed, 06 May 2026 23:55:26 +0000
Message-ID: <510895.rc3198199498@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f8bc35b21595@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f8bc35b21595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3198199498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
> @@ -96,8 +92,8 @@ buildGoModule rec {
>      make CFLAGS="-D__REMOVE_BPF_PRINTK -fno-stack-protector -Wno-unused-command-line-argument" \
>        NOSTRIP=y \
>        WEB_DIST=dist \
> -      AppName=${pname} \
> -      VERSION=${version} \
> +      AppName=${finalAttrs.pname} \

```suggestion
      AppName=daed \
```
