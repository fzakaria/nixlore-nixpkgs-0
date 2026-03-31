From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.9.0 -> 0.10.0
Date: Tue, 31 Mar 2026 21:13:01 +0000
Message-ID: <505359.c4165624519@nixpkgs.nixlore.dev>
In-Reply-To: <505359@nixpkgs.nixlore.dev>
References: <505359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505359#issuecomment-4165624519
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-505359-1]$ results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505359`
Commit: `ce16811f2687655ade4bee7d374f3a7323295696`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oniux
