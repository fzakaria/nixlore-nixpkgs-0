From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 16:07:04 +0000
Message-ID: <451362.rc2484884317@nixpkgs.nixlore.dev>
In-Reply-To: <451362.rc2484766492@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.rc2484766492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2484884317
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -43,8 +43,10 @@ These issues effectively list PRs the merge bot has interacted with.
>  To ensure security and a focused utility, the bot adheres to specific limitations:
>  
>  - The PR targets `master`, `staging`, or `staging-next`.
> -- The PR only touches files located under `pkgs/by-name/*`.
> -- The PR is authored by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/) or a [committer][@NixOS/nixpkgs-committers].
> +- The PR only touches packages located under `pkgs/by-name/*`.
> +- The PR is either:
> +  - approved or authored by a [committer][@NixOS/nixpkgs-committers], or

> Also: should it explicitly mention "the latest push is approved by a committer"?

I did not include that in the README. I think it's too much detail for what that tries to achieve. Feedback will be given, because the label will be removed once the approval doesn't count anymore - so people will be able to figure this out on their own.
