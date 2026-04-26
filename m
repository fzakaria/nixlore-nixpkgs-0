From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 2.3.1 -> 2.5.0
Date: Sun, 26 Apr 2026 08:11:54 +0000
Message-ID: <500019.c4321597559@nixpkgs.nixlore.dev>
In-Reply-To: <500019@nixpkgs.nixlore.dev>
References: <500019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500019#issuecomment-4321597559
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like their is a problem, will need to look into that
```
[nix-shell:~/.cache/nixpkgs-review/pr-500019]$ results/cobang-x86_64-linux/bin/cobang
Traceback (most recent call last):
  File "/nix/store/5w83vb3a674szpm2l3wmfxjjxg0jdhpk-cobang-2.5.0/bin/.cobang-wrapped", line 45, in <module>
    from cobang import app
  File "/nix/store/5w83vb3a674szpm2l3wmfxjjxg0jdhpk-cobang-2.5.0/share/cobang/cobang/app.py", line 45, in <module>
    from logbook import Logger
  File "/nix/store/xcxix97nvzfismhgiikfaxhbc35fx9h5-python3.13-logbook-1.9.2/lib/python3.13/site-packages/logbook/__init__.py", line 15, in <module>
    from .base import (
    ...<18 lines>...
    )
  File "/nix/store/xcxix97nvzfismhgiikfaxhbc35fx9h5-python3.13-logbook-1.9.2/lib/python3.13/site-packages/logbook/base.py", line 19, in <module>
    from typing_extensions import deprecated
ModuleNotFoundError: No module named 'typing_extensions'
```
