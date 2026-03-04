From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Wed, 04 Mar 2026 08:13:31 +0000
Message-ID: <495715.rc2882405368@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877967850@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877967850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2882405368
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
> @@ -1,27 +1,23 @@
>  {
> +  fetchzip,
> +  installFonts,
>    lib,
>    stdenvNoCC,
> -  fetchurl,

```
..>: use installFonts with `fetchFromGitHub` (instead of web.archive)
..>: 0-unstable-{2021-10-29 -> 2022-04-03}
```

These two commits needs to be in one unfortunately, since the original version `unstable-2021-10-29` doesn't exist in the GitHub repo.  The closest I see the commit on Oct 30, 2021:

https://github.com/janSa-tp/linja-pi-pu-lukin/commits/main/
