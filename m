From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Mon, 03 Nov 2025 08:02:14 +0000
Message-ID: <457652.rc2485605438@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2484751355@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2484751355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2485605438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -43,7 +43,7 @@ These issues effectively list PRs the merge bot has interacted with.
>  To ensure security and a focused utility, the bot adheres to specific limitations:
>  
>  - The PR targets `master`, `staging`, or `staging-next`.
> -- The PR only touches files located under `pkgs/by-name/*`.
> +- The PR only touches packages located under `pkgs/by-name/*`.

> That's a good edge-case to consider. Other edge-cases might include miscellaneous files _related_ to a package but not directly _part of_ the package.

Hm. I consider the enforced rules of by-name to mean that "everything related to a package is by definition inside the respective by-name folder".

> `pkgs/by-name/README.md` would satisfy the `allByName` constraint, though:

Uh, right, I see what you mean. Will be fixed in #458020.
