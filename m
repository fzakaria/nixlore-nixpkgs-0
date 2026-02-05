From: "hektor" <hektor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update claude code
Date: Thu, 05 Feb 2026 18:46:45 +0000
Message-ID: <487379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487379
X-GitHub-Login: hektor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



bumped the following packages:
- claude-code: 2.1.25 -> 2.1.32                                                                                                                                                                         
- vscode-extensions.anthropic.claude-code: 2.1.25 -> 2.1.32                                                                                                                                             
- claude-code-bin: 2.1.25 -> 2.1.32

see https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

## Things done

ran the following command
```
nix-shell maintainers/scripts/update.nix --argstr commit true --arg predicate '(path: pkg: builtins.elem path [["claude-code"] ["claude-code-bin"] ["vscode-extensions" "anthropic" "claude-code"]])'
```

as specified [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/claude-code/package.nix#L74)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487379
base-commit: bff373ed4a16d62da4276644fab04be6fe383f7a
