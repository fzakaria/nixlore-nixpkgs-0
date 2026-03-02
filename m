From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyicloud: remove pyproject patch
Date: Mon, 02 Mar 2026 13:38:16 +0000
Message-ID: <495555.rc2872509598@nixpkgs.nixlore.dev>
In-Reply-To: <495555.patch.ccd4f69e6092@nixpkgs.nixlore.dev>
References: <495555@nixpkgs.nixlore.dev> <495555.patch.ccd4f69e6092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495555#discussion_r2872509598
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools >= 77.0,< 80.10" setuptools
> +      --replace-fail "setuptools >= 77.0,< 82.1" setuptools

But we are using `80.10.1`, is this necessary?
