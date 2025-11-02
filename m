From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 11:24:53 +0000
Message-ID: <451362.rc2484766492@nixpkgs.nixlore.dev>
In-Reply-To: <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2484766492
X-GitHub-Login: MattSturgeon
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

```suggestion
  - approved by a [committer][@NixOS/nixpkgs-committers],
  - authored by a [committer][@NixOS/nixpkgs-committers], or
```
