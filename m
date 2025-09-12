From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.15 -> 2.0.16 (Fix regression in 2.0.15 preventing any updates)
Date: Fri, 12 Sep 2025 15:18:43 +0000
Message-ID: <442316.c3285695650@nixpkgs.nixlore.dev>
In-Reply-To: <442316@nixpkgs.nixlore.dev>
References: <442316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442316#issuecomment-3285695650
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did install firmware with 2.0.15 but only using local cab files, where the regression didn't appear for me.

If you want to keep the commit messages in the patches around, you can use something like `git am ~/.../nixpkgs/pkgs/by-name/fw/fwupd/*.patch` on a clean git worktree of 2.0.16 to apply the patches as commits and handle merge conflicts there. Afterwards create updated patch files with `git format-patch -o ~/.../nixpkgs/pkgs/by-name/fw/fwupd -M origin/main` and maybe some more flags depending on how the patch files where created originally.

Other than that, LGTM.
