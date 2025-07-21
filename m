From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.1475 -> 9.1.1566
Date: Mon, 21 Jul 2025 05:41:36 +0000
Message-ID: <426497.c3095281047@nixpkgs.nixlore.dev>
In-Reply-To: <426497@nixpkgs.nixlore.dev>
References: <426497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426497#issuecomment-3095281047
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 0d3a5cac50cb67e0e46c09f701453f503c59e372 `vim: 9.1.1475 -> 9.1.1566` broke `vim-full` build on `staging` as:

```
make[1]: *** [Makefile:1627: auto/wayland/wlr-data-control-unstable-v1.c] Error 2
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: wayland-scanner: command not found
OLD_PO_FILE_INPUT=yes msgfmt --no-convert -v -o de.mo de.po
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: wayland-scanner: command not found
```
