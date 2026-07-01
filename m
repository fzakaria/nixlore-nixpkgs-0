From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 19:36:06 +0000
Message-ID: <537429.rc3508593206@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3507733571@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3507733571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3508593206
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -449,8 +449,9 @@ rec {
> [...]
>    #
>  
> +  # For historical reasons, Nixpkgs's wasi32 (i.e., without a revision number) corresponds to WASI p1.
>    wasi32 = {
> -    config = "wasm32-unknown-wasi";
> +    config = "wasm32-unknown-wasip1";
>      useLLVM = true;
>    };

Yeah, does make sense to hit this at the same time as everything else.
