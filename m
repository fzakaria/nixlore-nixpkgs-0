From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-desktop: replace systemd dependency with systemdLibs
Date: Sun, 23 Aug 2026 08:41:16 +0000
Message-ID: <555248.r5002009471@nixpkgs.nixlore.dev>
In-Reply-To: <555248@nixpkgs.nixlore.dev>
References: <555248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555248#pullrequestreview-5002009471
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds reasonable to me, thanks!

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (c387c74648bc14fb5ebdb72a1703a9ad64e03777` at the time of writing) on `x86_64-linux:
  - Verified that `gnome-desktop` builds
  - Verified basic functionality of the GNOME desktop
  - Verified that applications started from GNOME shell correctly start in a new systemd scope (that seems to be a usage of gnome-desktop with systemd in gnome-shell, see [`src/shell-global.c`](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/aea20ca88b28d5097dcbb928bb93b87f749d9404/src/shell-global.c#L1197))

Maybe consider retargeting to `master`? Rebuilds are not that high.

Reviewed-by: thunze <thunze@users.noreply.github.com>
