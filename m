From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Thu, 04 Sep 2025 18:26:26 +0000
Message-ID: <440141.rc2323089496@nixpkgs.nixlore.dev>
In-Reply-To: <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2323089496
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    requests
> +    responses
> +    click
> +    jmespath
> +    ruamel-yaml

most of these must be from `optional-dependencies`, NOT from here: https://github.com/globus/globus-cli/blob/43533fa0daeed0720e6c702b58f32f11fefba168/pyproject.toml#L2

Nixpkgs Python builder also has that attr, look it up in the manual or among existing packages
```suggestion
```
