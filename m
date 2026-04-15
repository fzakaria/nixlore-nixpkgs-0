From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.118.0 -> 0.121.0
Date: Wed, 15 Apr 2026 00:13:10 +0000
Message-ID: <509068.c4248192637@nixpkgs.nixlore.dev>
In-Reply-To: <509068@nixpkgs.nixlore.dev>
References: <509068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509068#issuecomment-4248192637
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509068`
Commit: `5c20d0bb8c397de548971dd7252a7bafe32c1e97`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codex

---
Also tested basic usability of the main `codex` binary:
```
[nix-shell:~/.cache/nixpkgs-review/pr-509068]$ results/codex-x86_64-linux/bin/codex --help
Codex CLI

If no subcommand is specified, options will be forwarded to the interactive CLI.

Usage: codex [OPTIONS] [PROMPT]
       codex [OPTIONS] <COMMAND> [ARGS]

...

[nix-shell:~/.cache/nixpkgs-review/pr-509068]$ results/codex-x86_64-linux/bin/codex --version
codex-cli 0.120.0
```
Thanks for making the PR!
