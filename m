From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: unpin GCC
Date: Mon, 18 Aug 2025 06:40:50 +0000
Message-ID: <434553.rc2281433321@nixpkgs.nixlore.dev>
In-Reply-To: <434553.rc2281017369@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev> <434553.rc2281017369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553#discussion_r2281433321
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
> @@ -1,13 +1,13 @@
> [...]
>    openssl,
>    python3,
>    extraCmakeFlags ? [ ],
>  }:
> -gcc11Stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "ipp-crypto";
>    version = "2021.11.1";

> This is internal to `sgx-sdk`

Ah, I see. This also explains why there is no meta section, I guess.
