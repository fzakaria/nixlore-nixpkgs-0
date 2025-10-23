From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqwikswitch: 0.94 -> 1.0.0
Date: Thu, 23 Oct 2025 11:29:38 +0000
Message-ID: <454856.c3436449404@nixpkgs.nixlore.dev>
In-Reply-To: <454856@nixpkgs.nixlore.dev>
References: <454856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454856#issuecomment-3436449404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
homeassistant-test-qwikswitch> ==================================== ERRORS ====================================
homeassistant-test-qwikswitch> __________ ERROR collecting tests/components/qwikswitch/test_init.py ___________
homeassistant-test-qwikswitch> ImportError while importing test module '/build/source/tests/components/qwikswitch/test_init.py'.
homeassistant-test-qwikswitch> Hint: make sure your test modules/packages have valid Python names.
homeassistant-test-qwikswitch> Traceback:
homeassistant-test-qwikswitch> /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py:88: in import_module
homeassistant-test-qwikswitch>     return _bootstrap._gcd_import(name[level:], package, level)
homeassistant-test-qwikswitch>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homeassistant-test-qwikswitch> tests/components/qwikswitch/test_init.py:11: in <module>
homeassistant-test-qwikswitch>     from homeassistant.components.qwikswitch import DOMAIN
homeassistant-test-qwikswitch> homeassistant/components/qwikswitch/__init__.py:7: in <module>
homeassistant-test-qwikswitch>     from pyqwikswitch.async_ import QSUsb
homeassistant-test-qwikswitch> E   ModuleNotFoundError: No module named 'pyqwikswitch.async_'
```
Not for 2025.10.3 and no open PR in core yet.
