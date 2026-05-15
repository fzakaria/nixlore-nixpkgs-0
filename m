From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Fri, 15 May 2026 05:35:23 +0000
Message-ID: <519440.rc3246110166@nixpkgs.nixlore.dev>
In-Reply-To: <519440.patch.1641b0188d6d@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev> <519440.patch.1641b0188d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#discussion_r3246110166
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -112,7 +112,10 @@ rec {
>      };
>  
>      is_it_okay_with_arbitrary_envs = "shonuff";

As we are moving toward `__structuredAttrs = true` everywhere, direct-passing attributes usually becomes shell variables instead of environment variables.
