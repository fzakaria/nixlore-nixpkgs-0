From: "agersant" <agersant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 17:35:16 +0000
Message-ID: <500936.c4084361631@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4084361631
X-GitHub-Login: agersant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the help <3

@dec05eba Adding `programs.gpu-screen-recorder.enable = true;` to my config does fix the issue. 🎉

@js6pak My default shell is nushell (`users.users.myuser.shell = pkgs.nushell;`):

https://github.com/user-attachments/assets/2da7cf84-9700-4c70-8da1-844cd012227d

`/etc/shells` only contains:
```
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/nix/store/0550j0i8bmzxbcnzrg1g51zigj7y12ih-bash-interactive-5.3p9/bin/bash
/nix/store/0550j0i8bmzxbcnzrg1g51zigj7y12ih-bash-interactive-5.3p9/bin/sh
/bin/sh
```
