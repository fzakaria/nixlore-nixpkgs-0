From: "skorpy2009" <skorpy2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobang: add python dependency and update
Date: Wed, 20 May 2026 15:14:19 +0000
Message-ID: <521537.c4499815296@nixpkgs.nixlore.dev>
In-Reply-To: <521537@nixpkgs.nixlore.dev>
References: <521537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521537#issuecomment-4499815296
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me without typing_extensions for cobang-2.3.1
```

~ via ❄️  impure (shell)
➜ ^which cobang
/nix/store/qqzspv2hwmpzizcyzv7qp1sh0246m2v4-cobang-2.3.1/bin/cobang

~ via ❄️  impure (shell)
➜ cobang
Traceback (most recent call last):
  File "/nix/store/qqzspv2hwmpzizcyzv7qp1sh0246m2v4-cobang-2.3.1/bin/.cobang-wrapped", line 45, in <module>
    from cobang import app
  File "/nix/store/qqzspv2hwmpzizcyzv7qp1sh0246m2v4-cobang-2.3.1/share/cobang/cobang/app.py", line 45, in <module>
    from logbook import Logger
  File "/nix/store/xcxix97nvzfismhgiikfaxhbc35fx9h5-python3.13-logbook-1.9.2/lib/python3.13/site-packages/logbook/__init__.py", line 15, in <module>
    from .base import (
    ...<18 lines>...
    )
  File "/nix/store/xcxix97nvzfismhgiikfaxhbc35fx9h5-python3.13-logbook-1.9.2/lib/python3.13/site-packages/logbook/base.py", line 19, in <module>
    from typing_extensions import deprecated
ModuleNotFoundError: No module named 'typing_extensions'

```
