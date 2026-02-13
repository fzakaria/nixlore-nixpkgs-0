From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Fri, 13 Feb 2026 07:58:55 +0000
Message-ID: <489519.rc2802817237@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2795541852@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2795541852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2802817237
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

Amazing news! Do you have some link to this initiative that could be added as a comment to this list?

But I still would love to see examples I could reproduce (doesn't have to be exhaustive list of cases that fail, just some that fail, if issue is common shouldn't be hard to collect?).

For rules_python a bit inconclusive, docs still refer to system python needed for bootstrap, but otoh https://github.com/bazel-contrib/rules_python/pull/1929 is merged
For bash also would be good to have an example (additional fun is whether bash in the list should be the hacked bash or upstream(ok, nixpkgs version of) bash)
