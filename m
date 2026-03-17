From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python31{2,3}Packages.localstack-ext: build error due to missing dependencies
Date: Tue, 17 Mar 2026 16:02:59 +0000
Message-ID: <497663.rc2947874302@nixpkgs.nixlore.dev>
In-Reply-To: <497663.patch.776e3672eef1@nixpkgs.nixlore.dev>
References: <497663@nixpkgs.nixlore.dev> <497663.patch.776e3672eef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497663#discussion_r2947874302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
> @@ -52,7 +56,9 @@ buildPythonPackage rec {
>      pyotp
>      python-dateutil
>      python-jose
> +    pyyaml
>      requests
> +    rich
>      tabulate

```suggestion
    tabulate
    semver
```
