From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.8.1 -> 0.9.0
Date: Sat, 07 Mar 2026 15:34:31 +0000
Message-ID: <497129.r3908950246@nixpkgs.nixlore.dev>
In-Reply-To: <497129@nixpkgs.nixlore.dev>
References: <497129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497129#pullrequestreview-3908950246
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-497129]$ results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497129`
Commit: `53f17981d03197e1abac18e7053e86b065d9d2d0`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oniux

Reviewed-by: tnias <tnias@users.noreply.github.com>
