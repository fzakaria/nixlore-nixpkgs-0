From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clive: 0.12.12 -> 0.12.13
Date: Sun, 05 Oct 2025 13:07:17 +0000
Message-ID: <448737.c3369046951@nixpkgs.nixlore.dev>
In-Reply-To: <448737@nixpkgs.nixlore.dev>
References: <448737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448737#issuecomment-3369046951
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[nix-shell:~/.cache/nixpkgs-review/pr-448737]$ clive
┌──────────────────────────────────────────────────────────────┐
│            A new version (v0.12.13) is available!            │
│ See: https://github.com/koki-develop/clive/releases/v0.12.13 │
└──────────────────────────────────────────────────────────────┘
Automates terminal operations.

Usage:
  clive [command]

Available Commands:
  completion  Generate the autocompletion script for the specified shell
  help        Help about any command
  init        Create a config file
  start       Start cLive actions
  validate    Validate a config file

Flags:
  -h, --help      help for clive
  -v, --version   version for clive

Use "clive [command] --help" for more information about a command.

[nix-shell:~/.cache/nixpkgs-review/pr-448737]$ clive --version
clive version 0.12.13
```
@MisileLab can you investigate this?
