From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:43:42 +0000
Message-ID: <430636.rc2260729366@nixpkgs.nixlore.dev>
In-Reply-To: <430636.rc2260419800@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.rc2260419800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260729366
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -1,144 +0,0 @@
> [...]
> -  };
> -
> -  # On major changes, or when otherwise required, you *must* :
> -  # 1. reformat the patches,
> -  # 2. `git am path/to/00*.patch` them into a calamares worktree,
> -  # 3. rebase to the more recent calamares version,
> -  # 4. and export the patches again via
> -  #   `git -c format.signoff=false format-patch v${version} --no-numbered --zero-commit --no-signature`.

FWIW, I find the numbered patch format somewhat annoying when stuff is deleted and a bit noisy in diffs. Since we only have three patches here and probably don’t want to end up with more over time, maybe we should just focus on getting them upstreamed or dropped?

(But I don’t object to renumbering them for now.)
