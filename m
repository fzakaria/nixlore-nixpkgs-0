From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumdl: 0.3.2 -> 0.3.3
Date: Wed, 11 Nov 2026 10:50:42 +0000
Message-ID: <586610.rc4536965862@nixpkgs.nixlore.dev>
In-Reply-To: <586610.patch.2b211d83224c@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev> <586610.patch.2b211d83224c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610#discussion_r4536965862
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -4,49 +4,38 @@
>    rustPlatform,
>    installShellFiles,
>    pkg-config,
> -  gitMinimal,
>    rust-jemalloc-sys,
>    aws-lc,
> -  stdenv,
> +  stdenvNoCC,

It is not recommended here. See https://github.com/NixOS/nixpkgs/pull/485206#discussion_r2748687921


```suggestion
  stdenv,
```
