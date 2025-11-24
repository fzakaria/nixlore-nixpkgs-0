From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtc: Clean-up and fix cross-builds
Date: Mon, 24 Nov 2025 05:11:05 +0000
Message-ID: <450055.rc2554659423@nixpkgs.nixlore.dev>
In-Reply-To: <450055.rc2466983002@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev> <450055.rc2466983002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055#discussion_r2554659423
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -39,43 +43,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pkg-config
> -    which
>    ]
>    ++ lib.optionals pythonSupport [
> -    python
> -    python.pkgs.setuptools-scm
> +    python3
> +    setuptools-scm

> I'm unsure what you are trying to fix with this suggestion.

@RossSmyth `pkgs.setuptools-scm` does not exist.Which package are you referring to by replacing `python3Packages.setuptools-scm` (`python3.pkgs.setuptools-scm`) with `setuptools-scm`?
