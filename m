From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.standard-library: 2.2-unstable-2025-07-03 -> 2.3
Date: Mon, 11 Aug 2025 09:04:41 +0000
Message-ID: <430358.rc2266087287@nixpkgs.nixlore.dev>
In-Reply-To: <430358.patch.3da91e9f0ae3@nixpkgs.nixlore.dev>
References: <430358@nixpkgs.nixlore.dev> <430358.patch.3da91e9f0ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430358#discussion_r2266087287
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -7,13 +7,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      repo = "agda-stdlib";
>      owner = "agda";
> -    rev = "6f8af9452e7fac27bc3b3ad068793b538f07668e";
> -    hash = "sha256-LD6KasmQ9ZHRNQJ0N4wjyc6JiSkZpmyqQq9B0Wta1n0=";
> +    rev = "v${version}";
> +    hash = "sha256-V3EbpqkZK/yfGxLBntKTJO9kqqQogWYPStsQSdDyeLc=";

It seems this is wrong?

The log of the build job says:
```
error: hash mismatch in fixed-output derivation '/nix/store/v0rlz6srp9q41v45hh5anni8dpg4391l-source.drv':
         specified: sha256-V3EbpqkZK/yfGxLBntKTJO9kqqQogWYPStsQSdDyeLc=
            got:    sha256-JOeoek6OfyIk9vwTj5QUJU6LnRzwfiG0e0ysW6zbhZ8=
```
