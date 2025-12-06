From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sat, 06 Dec 2025 19:13:50 +0000
Message-ID: <467747.rc2595312079@nixpkgs.nixlore.dev>
In-Reply-To: <467747.patch.c1672895058a@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.patch.c1672895058a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595312079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/country-list/default.nix b/pkgs/development/python-modules/country-list/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchFromGitHub,
> +
> +  # build-system
> +  poetry-core,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "country_list";

```suggestion
  pname = "country-list";
```
https://nixos.org/manual/nixpkgs/unstable/#contributing
