From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.2 -> 1.8.1
Date: Mon, 14 Sep 2026 01:24:22 +0000
Message-ID: <562969.rc4001592077@nixpkgs.nixlore.dev>
In-Reply-To: <562969.rc4001536234@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev> <562969.rc4001536234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969#discussion_r4001592077
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -59,17 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals pythonSupport [
>      python
> -    python.pkgs.setuptools-scm
> +    # python.pkgs.meson-python
> +    # python.pkgs.setuptools-scm

It was a mistake, removed.
