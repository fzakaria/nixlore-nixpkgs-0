From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:17:56 +0000
Message-ID: <458786.rc2518278958@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.ca31461fe1e2@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.ca31461fe1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518278958
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -117,37 +178,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    highs
> -    protobuf
> -    python-protobuf
> +    abseil-cpp'
> +    highs'
> +    protobuf'
> +    python-protobuf'
>      python3.pkgs.immutabledict

Ah so we never even tried to make this work with non-default pythons 👌🏿
