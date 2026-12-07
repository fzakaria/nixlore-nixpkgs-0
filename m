From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: fix passthru test with CMake 4
Date: Mon, 07 Dec 2026 21:16:55 +0000
Message-ID: <598931.c7496395937@nixpkgs.nixlore.dev>
In-Reply-To: <598931@nixpkgs.nixlore.dev>
References: <598931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598931#issuecomment-7496395937
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598931 --eval local`
Commit: `f063f534f1a0244396c92dfeeb2333fd72337da8`

Output on `aarch64-darwin`:

```
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --no-instantiate --extra …
$ git checkout 1cf9fdd9bb38819e881c5bb4b3a0dfdf6dee5122
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --no-instantiate --meta  …
--------- Impacted packages on 'aarch64-darwin' ---------
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --extra-experimental-fea …
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/598931
```

No packages are impacted on `aarch64-darwin`, so nothing was built.
