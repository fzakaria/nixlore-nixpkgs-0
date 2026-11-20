From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:37:55 +0000
Message-ID: <517456.rc4645050223@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645050223
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-version/package.nix b/pkgs/by-name/am/ament-cmake-version/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = {
> +    inherit (ament-cmake-core.meta)
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +    description = "Ability to override the exported package version in the ament buildsystem";

Nitpickiest of nitpicks:


```suggestion
    description = "Ability to override the exported package version in the ament build system";
```
