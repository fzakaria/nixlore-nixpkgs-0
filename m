From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Tue, 13 Oct 2026 23:49:51 +0000
Message-ID: <572037.rc4265287273@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.da0c09db9fe8@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.da0c09db9fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265287273
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
> @@ -2,14 +2,9 @@
>    lib,
>    stdenv,
>    fetchFromSourcehut,
> -  lua5_5,
> +  fennel,

suggestion (blocking): Needed by the lines 18-22 suggestion.

```suggestion
  fetchpatch,
  fennel,
  lua5_5,
  makeWrapper,
```
