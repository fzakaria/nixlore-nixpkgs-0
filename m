From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: fix the passthru test with cudaSupport
Date: Mon, 07 Dec 2026 23:07:43 +0000
Message-ID: <598986.c7499018839@nixpkgs.nixlore.dev>
In-Reply-To: <598986@nixpkgs.nixlore.dev>
References: <598986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598986#issuecomment-7499018839
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598986 --eval local`
Commit: `951236d2e3a5556e3afc727bf6f27deaf8cc6800`

Output on `aarch64-darwin`:

```
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --no-instantiate --extra …
$ git checkout 59f525ded2fbe760f536a688152ed97e5d3f7996
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --no-instantiate --meta  …
--------- Impacted packages on 'aarch64-darwin' ---------
$ nix-eval-jobs --workers 15 --max-memory-size 2097 --extra-experimental-fea …
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/598986
```

No packages are impacted on `aarch64-darwin`, so nothing was built.
