From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Thu, 16 Jul 2026 17:28:54 +0000
Message-ID: <522767.c4994771393@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#issuecomment-4994771393
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @truh :) Did you find a solution for the problem? Im getting the same error. If I remove the shell init stuff from my zshrc Im still getting (I also get it with the shell init stuff because it doesnt work)
```
$ micromamba activate /path/to/env

'.mamba-wrapped' is running as a subprocess and can't modify the parent shell.
Thus you must initialize your shell before using activate and deactivate.

To initialize the current zsh shell, run:
    $ eval "$(.mamba-wrapped shell hook --shell zsh)"
and then activate or deactivate with:
    $ .mamba-wrapped activate
To automatically initialize all future (zsh) shells, run:
    $ .mamba-wrapped shell init --shell zsh --root-prefix=~/.local/share/mamba
If your shell was already initialized, reinitialize your shell with:
    $ .mamba-wrapped shell reinit --shell zsh
Otherwise, this may be an issue. In the meantime you can run commands. See:
    $ .mamba-wrapped run --help

Supported shells are {bash, zsh, csh, posix, xonsh, cmd.exe, powershell, fish, nu}.
critical libmamba Shell not initialized
```
