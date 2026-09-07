From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vizaio: init at 0.6.1
Date: Mon, 07 Sep 2026 00:03:46 +0000
Message-ID: <550231.c5563211958@nixpkgs.nixlore.dev>
In-Reply-To: <550231@nixpkgs.nixlore.dev>
References: <550231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550231#issuecomment-5563211958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pytest flags: -m pytest tests/components/vizio --dist=loadfile --showlocals
ImportError while loading conftest '/build/source/tests/components/vizio/conftest.py'.
tests/components/vizio/conftest.py:19: in <module>
    from homeassistant.components.vizio.const import DOMAIN
homeassistant/components/vizio/__init__.py:3: in <module>
    from vizaio import (
E   ImportError: cannot import name 'async_resolve_host' from 'vizaio' (/nix/store/llfz34j8xdz39axqj4kngwvj5rr1mw72-python3.14-vizaio-0.3.2/lib/python3.14/site-packages/vizaio/__init__.py)
```
