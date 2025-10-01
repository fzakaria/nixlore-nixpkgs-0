From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 2.4.0-rc1 -> 2.4.0-rc2
Date: Wed, 01 Oct 2025 13:02:44 +0000
Message-ID: <447638.rc2394501294@nixpkgs.nixlore.dev>
In-Reply-To: <447638.rc2394495400@nixpkgs.nixlore.dev>
References: <447638@nixpkgs.nixlore.dev> <447638.rc2394495400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447638#discussion_r2394501294
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -156,7 +156,7 @@ let
>              --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
>                "bashcompletiondir=$out/share/bash-completion/completions"
>  
> -          substituteInPlace ./cmd/arc_summary --replace-fail "/sbin/modinfo" "modinfo"
> +          substituteInPlace ./cmd/zarcsummary --replace-fail "/sbin/modinfo" "modinfo"

Hmm, odd that this didn't fail in ofborg's build of the package.
