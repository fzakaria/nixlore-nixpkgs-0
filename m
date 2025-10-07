From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:17:53 +0000
Message-ID: <432957.rc2411010493@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410503235@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410503235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411010493
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +    The package outputs to include.
> +    By default, only the default output is included.
> +
> +-   `extraPrefix` (default to `[ ]`):
> +    Root the result in directory `"$out${extraPrefix}"`, e.g. `"/share"`.
> +
> +-   `ignoreCollisions` (default: `false`):
> +    Don't fail the build upon content collisions.

I'll create a (sub)section for it.
