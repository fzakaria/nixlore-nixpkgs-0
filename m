From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 12:42:27 +0000
Message-ID: <432957.rc2410501154@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410501154
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +    and falls back to `lib.meta.defaultPriority` if not set.
> +
> +    The argument `paths` is passed as attribute `passthru.paths` to prevent unexpected context pollution.
> +    `passthru.paths` can be overridden with `<pkg>.overrideAttrs`.
> +
> +-   `extraOutputsToInstall` (default to `[ ]`):
> +    The package outputs to include.
> +    By default, only the default output is included.

```suggestion
```

This sentence doesn't make too much sense: too many defaults, unclear in general what the default output is.
