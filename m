From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nb-cli: 1.5.0 -> 1.6.0
Date: Mon, 22 Dec 2025 15:16:02 +0000
Message-ID: <473312.c3682502137@nixpkgs.nixlore.dev>
In-Reply-To: <473312@nixpkgs.nixlore.dev>
References: <473312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473312#issuecomment-3682502137
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close due to
```
nb-cli-1.6.0-test-version> building '/nix/store/8by6hg0bd8sgp8936xjl75pc0fq8a7ik-nb-cli-1.6.0-test-version.drv'
nb-cli-1.6.0-test-version> nb --version returned a non-zero exit code.
nb-cli-1.6.0-test-version> Traceback (most recent call last):
nb-cli-1.6.0-test-version>   File "{{storeDir}}/bin/.nb-wrapped", line 6, in <module>
nb-cli-1.6.0-test-version>     from nb_cli.__main__ import main
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/__init__.py", line 15, in <module>
nb-cli-1.6.0-test-version>     from .cli import run_sync
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/cli/__init__.py", line 8, in <module>
nb-cli-1.6.0-test-version>     from nb_cli.handlers import draw_logo
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/handlers/__init__.py", line 18, in <module>
nb-cli-1.6.0-test-version>     from .meta import draw_logo as draw_logo
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/handlers/meta.py", line 12, in <module>
nb-cli-1.6.0-test-version>     from nb_cli.config import (
nb-cli-1.6.0-test-version>     ...<4 lines>...
nb-cli-1.6.0-test-version>     )
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/config/__init__.py", line 11, in <module>
nb-cli-1.6.0-test-version>     from .parser import ConfigManager as ConfigManager
nb-cli-1.6.0-test-version>   File "{{storeDir}}/lib/python3.13/site-packages/nb_cli/config/parser.py", line 15, in <module>
nb-cli-1.6.0-test-version>     from packaging.requirements import Requirement
nb-cli-1.6.0-test-version> ModuleNotFoundError: No module named 'packaging'
```
