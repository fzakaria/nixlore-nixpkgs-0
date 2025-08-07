From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 13:56:24 +0000
Message-ID: <430636.rc2260419800@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3097286505@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3097286505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260419800
X-GitHub-Login: ElvishJerricco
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

I'd like to keep this patching scheme, so `0006-Remove-options-for-unsupported-partition-types.patch` and `global.patch` aren't right.
