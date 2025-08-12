From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 17:29:37 +0000
Message-ID: <433141.c3180312967@nixpkgs.nixlore.dev>
In-Reply-To: <433141@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141#issuecomment-3180312967
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433141`
Commit: `46afd6163adffef52626faef690ff885956bb652`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pypillowfight
- python312Packages.pypillowfight.dist
- python313Packages.pypillowfight
- python313Packages.pypillowfight.dist

---

Error logs: `aarch64-darwin`

python312Packages.pypillowfight
<pre>  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6rbp6nyr09q7nkf93m6gavaq380rz1a-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/ikkcfwpjglabs55gbd5a6zpnm090wcb7-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, pillowfight._clib, PIL._imagingmath (total: 3)
/nix/store/q6k9dw41xv7crrb6fjcy1w19jxzlrjcl-pytest-check-hook/nix-support/setup-hook: line 23: 71448 Segmentation fault: 11     /nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.pypillowfight
<pre>  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/sa3gx9y1w7jac3rd6waagw3zd4gg3mnh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, pillowfight._clib, PIL._imagingmath (total: 3)
/nix/store/qb8mlmvq6nvrbpj40hy8qlps0hgbxkhd-pytest-check-hook/nix-support/setup-hook: line 23: 71393 Segmentation fault: 11     /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>
