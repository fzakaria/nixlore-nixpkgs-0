From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 30 Jan 2026 21:45:46 +0000
Message-ID: <482846.rc2748079732@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2748079732
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    vulkan-utility-libraries
> +    zlib
> +    zstd
> +  ];
> +
> +  # This changes `ir/opt` to `ir/var/empty` in `externals/dynarmic/src/dynarmic/CMakeLists.txt`
> +  # making the build fail, as that path does not exist
> +  dontFixCmake = true;

This does nothing since https://github.com/NixOS/nixpkgs/pull/442167
```suggestion
```
