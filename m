From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Wed, 08 Oct 2025 07:03:51 +0000
Message-ID: <432957.rc2412804608@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410547640@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410547640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2412804608
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +
> +Unlike [`symlinkJoin`](#trivial-builder-symlinkJoin),
> +`buildEnv` takes special care of the outputs to link
> +and checks for content collisions across the paths by default.
> +Such functionalities make `buildEnv` suitable to construct environment wrappers such as an interpreter with modules or a program with extensions.
> +For example, [`python.withPackage`](#attributes-on-interpreters-packages) is based on `buildEnv`.
> +
> +The constructed package's layout is considered an implementation detail of `buildEnv`,

Update: Removed.
