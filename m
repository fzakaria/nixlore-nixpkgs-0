From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper: GUI won't work with service unless $SHELL is set to use bash
Date: Fri, 08 May 2026 17:56:34 +0000
Message-ID: <508022.c4408700145@nixpkgs.nixlore.dev>
In-Reply-To: <508022@nixpkgs.nixlore.dev>
References: <508022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508022#issuecomment-4408700145
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back when i made this issue I was using zsh, so my `$SHELL` was `/run/current-system/sw/bin/zsh`, now I'm on nushell and so it's `/run/current-system/sw/bin/nu` and the issue still occurs.
The content of my `/etc/shells` is missing path for them, maybe cuz I installed them throught home manager ?
```console
$ cat /etc/shells
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/nix/store/4bwbk4an4bx7cb8xwffghvjjyfyl7m2i-bash-interactive-5.3p9/bin/bash
/nix/store/4bwbk4an4bx7cb8xwffghvjjyfyl7m2i-bash-interactive-5.3p9/bin/sh
/bin/sh
```
