From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Wed, 23 Sep 2026 12:35:42 +0000
Message-ID: <564353.rc4082463233@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.5e244f0bdae0@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.5e244f0bdae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4082463233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -46,7 +46,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> -    setuptools
> +    setuptools_80 # build requires pkg_resources

According to the changelog, 0.21.1 should no longer require that https://github.com/search?q=repo%3Ablue-yonder%2Ftsfresh+pkg_resources&type=code
