From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Single package fixpoint step 2: add `mkPackage`
Date: Mon, 13 Apr 2026 07:57:34 +0000
Message-ID: <509008.rc3071585767@nixpkgs.nixlore.dev>
In-Reply-To: <509008.patch.b8b99fc2e718@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev> <509008.patch.b8b99fc2e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008#discussion_r3071585767
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
> @@ -0,0 +1,626 @@
> [...]
> +      - `env = { ... }` extraction: top-level merge, plus nested
> +        `structuredAttrs.env` under `__structuredAttrs = true`
> +      - `cmakeFlags` / `mesonFlags` computation, including cross-
> +        compilation flags from `pkgs/build-support/lib/cmake.nix`
> +        and `pkgs/build-support/lib/meson.nix`
> +      - `NIX_MAIN_PROGRAM` injection from `meta.mainProgram`
> +
> +    Historically these were hand-rolled inside `mk-derivation.nix`,

`mk-derivation.nix` basically does not have history, so I don't understand what this is about.

Please only document the final state of things.
