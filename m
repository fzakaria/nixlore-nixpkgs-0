From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.perplexityai: 0.42.0 -> 0.46.1
Date: Mon, 16 Nov 2026 22:01:42 +0000
Message-ID: <589119.rc4592211084@nixpkgs.nixlore.dev>
In-Reply-To: <589119.patch.e61d97312f2b@nixpkgs.nixlore.dev>
References: <589119@nixpkgs.nixlore.dev> <589119.patch.e61d97312f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589119#discussion_r4592211084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
> @@ -4,55 +4,45 @@
>    fetchFromGitHub,
>  
>    # build-system
> -  hatch-fancy-pypi-readme,
> -  hatchling,
> +  setuptools,
> +  wheel,

```suggestion
```
