From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 13 Aug 2026 13:36:53 +0000
Message-ID: <551532.c5281161914@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5281161914
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 I can build the package but when I try to run the built artifacts i get this error:
```
Traceback (most recent call last):
  File "/nix/store/pikfghpmm40pfysapv7ks4pp8mbwcygh-proton-vpn-cli-1.0.3/bin/.protonvpn-wrapped", line 6, in <module>
    from proton.vpn.cli import main
  File "/nix/store/pikfghpmm40pfysapv7ks4pp8mbwcygh-proton-vpn-cli-1.0.3/lib/python3.14/site-packages/proton/vpn/cli/__init__.py", line 30, in <module>
    from proton.session.exceptions import ProtonAPIError, ProtonAPINotReachable
  File "/nix/store/i2swhridajd8wqhvn83pqighbv0q47wy-python3.13-proton-core-0.7.0/lib/python3.13/site-packages/proton/session/__init__.py", line 19, in <module>
    from .api import Session # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i2swhridajd8wqhvn83pqighbv0q47wy-python3.13-proton-core-0.7.0/lib/python3.13/site-packages/proton/session/api.py", line 27, in <module>
    from .srp import User as PmsrpUser
  File "/nix/store/i2swhridajd8wqhvn83pqighbv0q47wy-python3.13-proton-core-0.7.0/lib/python3.13/site-packages/proton/session/srp/__init__.py", line 19, in <module>
    from . import _pysrp
  File "/nix/store/i2swhridajd8wqhvn83pqighbv0q47wy-python3.13-proton-core-0.7.0/lib/python3.13/site-packages/proton/session/srp/_pysrp.py", line 34, in <module>
    from .util import (PM_VERSION, SRP_LEN_BYTES, SALT_LEN_BYTES, bytes_to_long, custom_hash,
                       get_random_of_length, hash_password, long_to_bytes)
  File "/nix/store/i2swhridajd8wqhvn83pqighbv0q47wy-python3.13-proton-core-0.7.0/lib/python3.13/site-packages/proton/session/srp/util.py", line 20, in <module>
    import bcrypt
  File "/nix/store/lx979k9xcm6jxk4f5v0wlcqv0iswad09-python3.13-bcrypt-5.0.0/lib/python3.13/site-packages/bcrypt/__init__.py", line 13, in <module>
    from ._bcrypt import (
    ...<11 lines>...
    )
ModuleNotFoundError: No module named 'bcrypt._bcrypt'
```
