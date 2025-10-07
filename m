From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 12:03:11 +0000
Message-ID: <432957.rc2410394029@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410394029
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +Unlike [`symlinkJoin`](#trivial-builder-symlinkJoin),
> +`buildEnv` takes special care of the outputs to link
> +and checks for content collisions across the paths by default.
> +Such functionalities make `buildEnv` suitable to construct environment wrappers such as an interpreter with modules or a program with extensions.
> +For example, [`python.withPackage`](#attributes-on-interpreters-packages) is based on `buildEnv`.
> +
> +The constructed package's layout is considered an implementation detail of `buildEnv`,
> +which is not (necessarily) equivalent to that generated with `lndir` or constructed with `symlinkJoin`.

Everywhere in this file, I have a nit. The style is [one line per sentence](https://github.com/NixOS/nixpkgs/pull/421062).
