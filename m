From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Wed, 15 Oct 2025 00:49:07 +0000
Message-ID: <432957.rc2430845141@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410536978@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410536978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2430845141
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> +# buildEnv {#sec-buildEnv}
> +
> +`buildEnv` constructs a derivation containing directories and symbolic links,
> +which resembles the profile layout where a list of derivations or store paths are installed.

We could also consider formalizing the term *profile*, which is "a directory of symlinks to files in the Nix store." 

- https://hydra.nixos.org/build/310113865/download/1/manual/command-ref/files/profiles.html
