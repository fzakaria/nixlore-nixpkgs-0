From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 16:03:59 +0000
Message-ID: <437934.rc2307879519@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307773840@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307773840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307879519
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

> `singleSystem` seems eminently cuttable in a world with `quickTest`.

True, that's better. Will do that. Then I can also use `baseline`, because it's not contrasted with `singleSystem`.
