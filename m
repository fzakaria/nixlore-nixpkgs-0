From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:50:22 +0000
Message-ID: <437934.rc2307847100@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307773840@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307773840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307847100
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -240,29 +240,44 @@ let
>  
>    compare = callPackage ./compare { };
>  
> +  all =

Well it's in contrast to `singleSystem`. I can also call this `allSystems`. You don't need to use it as a baseline, you can also use it to just check eval on all platforms.
