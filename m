From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 1.7.0 -> 1.8.1
Date: Sat, 26 Jul 2025 07:52:37 +0000
Message-ID: <425603.c3121466947@nixpkgs.nixlore.dev>
In-Reply-To: <425603@nixpkgs.nixlore.dev>
References: <425603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425603#issuecomment-3121466947
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got a hash mismatch for the vendor hash.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/7iwx3lr0dbws2dgrszyjdm7xd7r80p6r-mods-1.8.1-go-modules.drv':
>         likely URL: (unknown)
>          specified: sha256-jtSuSKy6GpWrJAXVN2Acmtj8klIQrgJjNwgyRZIyqyY=
>             got:    sha256-Io6aNX7z6UvEAIt4qrxF0DA7/yqc8XIMG/bRVlE3nQU=
> ```

Mmh, weird. Now I get one too, on linux. I'm not sure why I get different hashes for darwin and linux.

aarch64-linux:

```sh
error: build of '/nix/store/7jxi2si8j1nb4611nc3pig9174v4v3hf-mods-1.8.1-go-modules.drv' on 'ssh-ng://builder@linux-builder' failed: hash mismatch in fixed-output derivation '/nix/store/7jxi2si8j1nb4611nc3pig9174v4v3hf-mods-1.8.1-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-Io6aNX7z6UvEAIt4qrxF0DA7/yqc8XIMG/bRVlE3nQU=
```

aarch64-darwin:

```sh
error: hash mismatch in fixed-output derivation '/nix/store/jbkk9lgfwdddw7g7qjkmk3n065vhsrcd-mods-1.8.1-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-jtSuSKy6GpWrJAXVN2Acmtj8klIQrgJjNwgyRZIyqyY=
```
