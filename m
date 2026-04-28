From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: build harper-cli
Date: Tue, 28 Apr 2026 16:00:28 +0000
Message-ID: <514065.r4190452184@nixpkgs.nixlore.dev>
In-Reply-To: <514065@nixpkgs.nixlore.dev>
References: <514065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514065#pullrequestreview-4190452184
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It still builds `harper-ls`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-514065]$ ls ./results/harper-x86_64-linux/bin/
harper-cli  harper-ls
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514065`
Commit: `2e6136f3d3564608d3332d709ea996bc938b4ed4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vscode-extensions.elijah-potter.harper

  :white_check_mark: 1 package built:

- harper

Reviewed-by: sumnerevans <sumnerevans@users.noreply.github.com>
