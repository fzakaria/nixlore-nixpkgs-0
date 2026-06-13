From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 01:55:05 +0000
Message-ID: <520061.rc3407131892@nixpkgs.nixlore.dev>
In-Reply-To: <520061.rc3253344523@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.rc3253344523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407131892
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -688,23 +729,22 @@ We use jbidwatcher as an example for a discontinued project here.
> [...]
> -1. Test if the changes introduced any issues by running `nix-env -qaP -f . --show-trace`.
> +2. Test if the changes introduced any issues by running `nix-env -qaP -f . --show-trace`.
>     It should show the list of packages without errors.
> -1. Commit the changes.
> -   Explain again why the package was removed.
> +3. Commit the changes.
> +   Explain why the package was removed.
>     If it was declared discontinued upstream, add a link to the source.

I think this depends. I see commit messages as serving two purposes:
1. give a motivation for the changes, or explain intent
   - diffs rarely speak for themselves in terms of _why_ something was done
2. summarize large changes
   - this is _by definition_ repeating what's in the diff
   - but it's only relevant for _large_ diffs, where someone might prefer to understand the changes by reading the commit message instead of its patches
