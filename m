From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Wed, 27 Aug 2025 18:09:46 +0000
Message-ID: <437325.rc2304926942@nixpkgs.nixlore.dev>
In-Reply-To: <437325.patch.6a2ab79946bf@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev> <437325.patch.6a2ab79946bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#discussion_r2304926942
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -51,6 +52,8 @@ let
>          inherit version src;
>  
>          MIX_ENV = mixEnv;
> +        MIX_TARGET = mixTarget;

Is there a risk in setting MIX_TARGET to host for non-cross setups?
