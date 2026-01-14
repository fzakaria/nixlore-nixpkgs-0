From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.6.1 -> 0.7.0
Date: Wed, 14 Jan 2026 17:27:08 +0000
Message-ID: <480074.c3750700282@nixpkgs.nixlore.dev>
In-Reply-To: <480074@nixpkgs.nixlore.dev>
References: <480074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480074#issuecomment-3750700282
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-480074]$ results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org | grep -q "Congratulations. This browser is configured to use Tor." && printf PASS || printf FAIL; echo ": with oniux check.torproject.org"
PASS: with oniux check.torproject.org

[nix-shell:~/.cache/nixpkgs-review/pr-480074]$
```
---

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480074`
Commit: `52aaf33cdd0b5b44fed3fd20827e4caf0e3c99d4`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oniux
