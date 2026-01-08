From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Thu, 08 Jan 2026 19:13:40 +0000
Message-ID: <450796.rc2673557885@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2668340327@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2668340327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2673557885
X-GitHub-Login: Ericson2314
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

Sounds good!
