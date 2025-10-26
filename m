From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binstall: 1.15.7 -> 1.15.9, fix CVE-2025-62518, add versionCheckHook
Date: Sun, 26 Oct 2025 14:35:04 +0000
Message-ID: <455310.rc2463854518@nixpkgs.nixlore.dev>
In-Reply-To: <455310.patch.b3c050b9c8de@nixpkgs.nixlore.dev>
References: <455310@nixpkgs.nixlore.dev> <455310.patch.b3c050b9c8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455310#discussion_r2463854518
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
> @@ -6,20 +6,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "cargo-bins";
>      repo = "cargo-binstall";
> -    rev = "v${version}";
> -    hash = "sha256-EQhEI4MqYNwjqb8awROTLfxjGsoPKeT7VHt642uSgCc=";
> +    tag = "v${version}";
> +    hash = "sha256-myg2HrPAi5GSxG6pY91r8b3R6X3+tLzWQfZfI5zefns=";

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/40n72viiv3yqdckwmdiaf0nirpms3ipp-source.drv':
┃          specified: sha256-myg2HrPAi5GSxG6pY91r8b3R6X3+tLzWQfZfI5zefns=
┃             got:    sha256-v/tilaoDLZDV0VbMTT/DfqSNO4Ezyu3AWGzMftMubqc=
```
