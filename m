From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gstools: 1.6.1 -> 1.7.0
Date: Wed, 23 Jul 2025 17:08:27 +0000
Message-ID: <426988.rc2226190540@nixpkgs.nixlore.dev>
In-Reply-To: <426988.patch.21bdd3714f63@nixpkgs.nixlore.dev>
References: <426988@nixpkgs.nixlore.dev> <426988.patch.21bdd3714f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426988#discussion_r2226190540
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gstools-cython/default.nix b/pkgs/development/python-modules/gstools-cython/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "gstools_cython"
> +  ];
> +
> +  meta = {
> +    description = "Cython backend for GSTools";
> +    homepage = "https://github.com/GeoStat-Framework/GSTools-Cython";
> +    changelog = "https://github.com/GeoStat-Framework/GSTools-Cython/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/GeoStat-Framework/GSTools-Cython/blob/${src.tag}/CHANGELOG.md";
```
