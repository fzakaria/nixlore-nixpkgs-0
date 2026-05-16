From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-ledger: fix tests on darwin
Date: Sat, 16 May 2026 17:07:19 +0000
Message-ID: <520999.r4303986457@nixpkgs.nixlore.dev>
In-Reply-To: <520999@nixpkgs.nixlore.dev>
References: <520999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520999#pullrequestreview-4303986457
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520999`
Commit: `72631b97e109f1d028eb6aaf5f1256c5303539da`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- age-plugin-ledger
```
[nix-shell:~/.cache/nixpkgs-review/pr-520999]$ ./results/age-plugin-ledger-aarch64-darwin/bin/age-plugin-ledger --version
age-plugin-ledger 0.1.2

[nix-shell:~/.cache/nixpkgs-review/pr-520999]$ ./results/age-plugin-ledger-aarch64-darwin/bin/age-plugin-ledger --help
Usage: ./results/age-plugin-ledger-aarch64-darwin/bin/age-plugin-ledger [OPTIONS]

Optional arguments:
  -h, --help                  Print this help message and exit.
  -V, --version               Print version info and exit.
  --age-plugin STATE-MACHINE  Run the given age plugin state machine. Internal use only.
  -i, --identity              Print identities stored in connected Ledger Nano.
  -l, --list                  List recipients for age identities in connected Ledger Nano.
```

Reviewed-by: gefla <gefla@users.noreply.github.com>
