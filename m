From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:34:28 +0000
Message-ID: <517456.rc4645012612@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645012612
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-google-benchmark/package.nix b/pkgs/by-name/am/ament-cmake-google-benchmark/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  ament-cmake-export-dependencies,
> +  ament-cmake-python,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "ament-cmake-google-benchmark";
> +  pyproject = false; # cmake

I like this pattern quite a lot actually. Is there any reason this wouldn't work for e.g. `ament-cmake-core`?
