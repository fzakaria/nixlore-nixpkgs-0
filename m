From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] quien: init at 0.12.0
Date: Sat, 18 Apr 2026 03:35:40 +0000
Message-ID: <509321.r4133419388@nixpkgs.nixlore.dev>
In-Reply-To: <509321@nixpkgs.nixlore.dev>
References: <509321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509321#pullrequestreview-4133419388
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding the package!
Could you please also include the update script?

---

Looks like `quien` also supports completions via `quien completion` command:
```
❯ results/quien-x86_64-linux/bin/quien completion --help
Generate the autocompletion script for quien for the specified shell.
See each sub-command's help for details on how to use the generated script.

Usage:
  quien completion [command]

Available Commands:
  bash        Generate the autocompletion script for bash
  fish        Generate the autocompletion script for fish
  powershell  Generate the autocompletion script for powershell
  zsh         Generate the autocompletion script for zsh

```

Could you add them to the build using `installShellCompletion`? 
For example like:  https://github.com/NixOS/nixpkgs/blob/5f007b7bd0c122a28aefb4ed80a3737a0b65afec/pkgs/development/tools/kustomize/4.nix#L39-L44
