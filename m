From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: fix repository initialization checks
Date: Sat, 26 Sep 2026 17:53:27 +0000
Message-ID: <560908.r5326802895@nixpkgs.nixlore.dev>
In-Reply-To: <560908@nixpkgs.nixlore.dev>
References: <560908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560908#pullrequestreview-5326802895
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested that `--no-lock` actually makes `restic cat config` succeed when the repository is locked, so that alone probably fixes this specific situation. But the additional guard makes sense given that we only want to init when the repository does not exist.

Thanks!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560908 --package restic.tests`
Commit: `e93369306761124f88fcb4bde02fa6a09bc8c8c5`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- restic.tests.restic

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
