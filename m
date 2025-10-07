From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 12:55:16 +0000
Message-ID: <432957.rc2410538929@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410538929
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
> +
> +Unlike [`symlinkJoin`](#trivial-builder-symlinkJoin),
> +`buildEnv` takes special care of the outputs to link
> +and checks for content collisions across the paths by default.

Reference here to content collision without definition. IMO it's not clear _what_ a "content collision" is.
