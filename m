From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 19:48:50 +0000
Message-ID: <517881.rc3391087816@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3391087816
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -280,7 +279,11 @@ let
>          let
>  
>            # For definitions that have an associated option
> -          declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
> +          declaredConfig =

👍 Seems lgtm based on the described axioms

Nit: could name the first variable `_n:` since its unused.
