From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:38:26 +0000
Message-ID: <517456.rc4645057633@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645057633
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-test/package.nix b/pkgs/by-name/am/ament-cmake-test/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    inherit (ament-cmake-core.meta)
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +    description = "Ability to add tests in the ament buildsystem in CMake";

You get the picture

```suggestion
    description = "Ability to add tests in the ament build system in CMake";
```
