From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 23 Oct 2025 22:23:32 +0000
Message-ID: <432957.rc2457631833@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410536978@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410536978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2457631833
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> +# buildEnv {#sec-buildEnv}
> +
> +`buildEnv` constructs a derivation containing directories and symbolic links,
> +which resembles the profile layout where a list of derivations or store paths are installed.

How about we come up with a description that alludes to both profiles and environments, acknowledging common usage to construct "environments" and its historic similarity to `nix-env`?

It would be good if we used similar terminology to the nix manual, but I don't think perfecting the description should block the PR.
