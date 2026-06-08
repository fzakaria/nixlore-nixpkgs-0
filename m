From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.overriding: attach fetchgit tests
Date: Mon, 08 Jun 2026 07:24:50 +0000
Message-ID: <528679.rc3371434526@nixpkgs.nixlore.dev>
In-Reply-To: <528679.rc3369991694@nixpkgs.nixlore.dev>
References: <528679@nixpkgs.nixlore.dev> <528679.rc3369991694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528679#discussion_r3371434526
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -147,11 +148,30 @@ let
>        };
>      };
>  
> +  /**
> +    Take two positional arguments `fakeHash` and `partialHash`.
> +    Return a modified version of fakeHash whose hash body is partially substituted by `partialHash` from the beginning.

Addressed.
