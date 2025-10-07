From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 12:54:42 +0000
Message-ID: <432957.rc2410536978@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410536978
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> +# buildEnv {#sec-buildEnv}
> +
> +`buildEnv` constructs a derivation containing directories and symbolic links,
> +which resembles the profile layout where a list of derivations or store paths are installed.

Link to https://nix.dev/manual/nix/latest/command-ref/nix-env.html for the Nix side of this.

There, it says:

> Environments are sets of software packages available to a user at some point in time. In other words, they are a synthesized view of the programs available in the Nix store.

What do you think about standardizing on the framing of "environment" instead of "symlink tree" or other implementation-specific wording for what's returned?
