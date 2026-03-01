From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromRadicle: simplify
Date: Sun, 01 Mar 2026 19:03:11 +0000
Message-ID: <495576.rc2869670274@nixpkgs.nixlore.dev>
In-Reply-To: <495576.patch.49f00a503bb5@nixpkgs.nixlore.dev>
References: <495576@nixpkgs.nixlore.dev> <495576.patch.49f00a503bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495576#discussion_r2869670274
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -2,7 +2,8 @@
>  
>  lib.makeOverridable (
>    {
> -    seed,
> +    seed ? "seed.radicle.xyz",

We intentionally didn't specify a default value here, see https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280994449
