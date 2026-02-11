From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.7.0 -> 0.8.1
Date: Wed, 11 Feb 2026 13:54:24 +0000
Message-ID: <486714.c3884586869@nixpkgs.nixlore.dev>
In-Reply-To: <486714@nixpkgs.nixlore.dev>
References: <486714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486714#issuecomment-3884586869
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.
```
[nix-shell:~/.cache/nixpkgs-review/pr-486714-2]$ results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486714`
Commit: `0a2bc463551507e55ecaf4796909fd51f650a087`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oniux
