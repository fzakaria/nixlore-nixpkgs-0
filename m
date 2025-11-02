From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 10:44:13 +0000
Message-ID: <457652.rc2484751355@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484751355
X-GitHub-Login: MattSturgeon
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

How does it handle touching non-package files, e.g. release notes or READMEs?

Would it be more accurate to say:

```suggestion
- All files touched by the PR are located under `pkgs/by-name/`.
```

Or even simpler:

```suggestion
- All changed files are located under `pkgs/by-name/`.
```


?
