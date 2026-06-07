From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.overriding: attach fetchgit tests
Date: Sun, 07 Jun 2026 19:58:14 +0000
Message-ID: <528679.rc3369991694@nixpkgs.nixlore.dev>
In-Reply-To: <528679.patch.eb76b9877060@nixpkgs.nixlore.dev>
References: <528679@nixpkgs.nixlore.dev> <528679.patch.eb76b9877060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528679#discussion_r3369991694
X-GitHub-Login: MattSturgeon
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

Might be worth adding _why_ we do this; i.e. to assert that a _specific_ fake-hash-variant is used by an overridden FOD.
