From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: 3.8.3 -> 3.9.6
Date: Mon, 24 Aug 2026 08:25:00 +0000
Message-ID: <555896.rc3841776291@nixpkgs.nixlore.dev>
In-Reply-To: <555896.patch.59357f6554eb@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev> <555896.patch.59357f6554eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896#discussion_r3841776291
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -6,7 +6,7 @@
>    makeBinaryWrapper,
>    nodejs,
>    pnpmConfigHook,
> -  pnpm_10,
> +  pnpm_11,

[This is the default now](https://search.nixos.org/packages?channel=unstable&query=pnpm), so we can use `pnpm`.
