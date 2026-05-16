From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Sat, 16 May 2026 02:37:03 +0000
Message-ID: <519440.rc3251866402@nixpkgs.nixlore.dev>
In-Reply-To: <519440.rc3246109576@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev> <519440.rc3246109576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#discussion_r3251866402
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -112,7 +112,10 @@ rec {
>      };
>  
>      is_it_okay_with_arbitrary_envs = "shonuff";
> -  };
> +
> +    # finalAttrs proof-of-life
> +    passthru.version = finalAttrs.version;

I see, so there's no need to change it.
