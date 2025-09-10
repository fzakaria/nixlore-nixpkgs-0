From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypiserver: 2.3.2 -> 2.4.0
Date: Wed, 10 Sep 2025 05:50:46 +0000
Message-ID: <434976.r3204520035@nixpkgs.nixlore.dev>
In-Reply-To: <434976@nixpkgs.nixlore.dev>
References: <434976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434976#pullrequestreview-3204520035
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
❯ ./result/bin/pypi-server --help
Traceback (most recent call last):
  File "/nix/store/wmv3dnkhdvq7jm7iqfp9gmi2m9jcm0dd-python3.13-pypiserver-2.4.0/bin/.pypi-server-wrapped", line 6, in <module>
    from pypiserver.__main__ import main
  File "/nix/store/wmv3dnkhdvq7jm7iqfp9gmi2m9jcm0dd-python3.13-pypiserver-2.4.0/lib/python3.13/site-packages/pypiserver/__init__.py", line 7, in <module>
    from pypiserver.bottle_wrapper import Bottle
  File "/nix/store/wmv3dnkhdvq7jm7iqfp9gmi2m9jcm0dd-python3.13-pypiserver-2.4.0/lib/python3.13/site-packages/pypiserver/bottle_wrapper/__init__.py", line 5, in <module>
    from pypiserver.bottle_wrapper.bottle import *
  File "/nix/store/wmv3dnkhdvq7jm7iqfp9gmi2m9jcm0dd-python3.13-pypiserver-2.4.0/lib/python3.13/site-packages/pypiserver/bottle_wrapper/bottle.py", line 38, in <module>
    import base64, cgi, email.utils, functools, hmac, itertools, mimetypes,\
            os, re, subprocess, sys, tempfile, threading, time, warnings, hashlib
ModuleNotFoundError: No module named 'cgi'
```
