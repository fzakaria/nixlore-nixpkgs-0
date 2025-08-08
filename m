From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Fri, 08 Aug 2025 08:18:28 +0000
Message-ID: <430636.rc2262264661@nixpkgs.nixlore.dev>
In-Reply-To: <430636.rc2260419800@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.rc2260419800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2262264661
X-GitHub-Login: K900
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

I've done the opposite - renamed the patches to NOT be numbered, as they're not actually ordered in any meaningful way.
