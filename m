From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:00:11 +0000
Message-ID: <435596.c3211213432@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3211213432
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting CI [failure](https://github.com/NixOS/nixpkgs/actions/runs/17132102986/job/48598837555) for `nixpkgs-vet`:

```
building '/nix/store/c597vvqnp1c9d00p38pxp0gpax7jr3ax-nixpkgs-vet.drv'...
error: SQLite database '/build/tmp.ZkNPukokVI/db/db.sqlite' is busy
- Nix evaluation failed for some package in `pkgs/by-name`, see error above
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
```

I wonder.. whether that appears in the same case that the "symlink creation errors" have appeared in before...
