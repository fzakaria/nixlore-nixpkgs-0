From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Wed, 23 Jul 2025 10:51:05 +0000
Message-ID: <427460.rc2225145980@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2223567653@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2223567653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2225145980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
>            includes = [ "*" ];
>            priority = 1;
>          };
> +
> +        # TODO: Upstream this into treefmt eventually?

I think the treefmt-nix integration could be more elaborate than just a simple tool - it should re-use the *other* formatters configured via treefmt. Thus, I opened https://github.com/numtide/treefmt-nix/issues/387 to discuss this first.
