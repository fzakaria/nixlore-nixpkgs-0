From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Fri, 09 Jan 2026 05:36:43 +0000
Message-ID: <450796.rc2674905653@nixpkgs.nixlore.dev>
In-Reply-To: <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2674905653
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -341,32 +341,48 @@ rec {
> [...]
>      useLLVM = true;
>    };
>  
> +  # mingw-64 back compat
> +  mingw32 = mingw-msvcrt-i686;
> +  mingwW64 = mingw-msvcrt-x86_64;
> +  ucrt64 = ucrt-x86_64;
> +  ucrtAarch64 = ucrt-aarch64;

```suggestion
  ucrt64 = mingw-ucrt-x86_64;
  ucrtAarch64 = mingw-ucrt-aarch64;
```
