From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-worktree-switcher: 0.2.4 -> 0.2.6
Date: Thu, 02 Oct 2025 16:13:15 +0000
Message-ID: <447031.c3362033325@nixpkgs.nixlore.dev>
In-Reply-To: <447031@nixpkgs.nixlore.dev>
References: <447031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447031#issuecomment-3362033325
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package itself works though I probably found a bug upstream:
```
[nix-shell:~/Projects/nixpkgs.git]$ wt names
basename: extra operand ‘/home/.../Projects/nixpkgs.git/wt/add_EDMarketConnector’
Try 'basename --help' for more information.
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447031`
Commit: `00a9793220f8547c14011d9f78dd38c2035ca734`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- git-worktree-switcher
