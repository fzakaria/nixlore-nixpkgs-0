From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:23:24 +0000
Message-ID: <432957.rc2411028533@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410523501@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410523501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411028533
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +
> +-   `checkCollisionContents` (default: `true`):
> +    If there is a collision,
> +    check whether the contents and permissions match;
> +    and only if not, throw a collision error.
> +
> +-   `manifest` (default: `""`):
> +    The manifest file (if any).

I guess it would be some structured plain-text file placed at the project root to define a package, something like `manifest.json`, `package.json` and `pyproject.toml`.

Frankly speaking, I don't think those are special enough to occupy a dedicated `buildEnv` argument. Does it have some even more important role to play in, e.g., the module system profile definition?
