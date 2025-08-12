From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 17:35:09 +0000
Message-ID: <433141.c3180339614@nixpkgs.nixlore.dev>
In-Reply-To: <433141@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141#issuecomment-3180339614
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433141`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16916182120

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pypillowfight
- python312Packages.pypillowfight.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.pypillowfight
- python313Packages.pypillowfight.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pypillowfight
- python312Packages.pypillowfight.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.pypillowfight
- python313Packages.pypillowfight.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pypillowfight
- python312Packages.pypillowfight.dist
- python313Packages.pypillowfight
- python313Packages.pypillowfight.dist

---

Error logs: `x86_64-darwin`

python312Packages.pypillowfight
<pre>  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, pillowfight._clib, PIL._imagingmath (total: 3)
/nix/store/rafmc6acnni0jgn5y79dn62xjnm24sdx-pytest-check-hook/nix-support/setup-hook: line 23:  4677 Segmentation fault: 11     /nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.pypillowfight
<pre>  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, pillowfight._clib, PIL._imagingmath (total: 3)
/nix/store/0i7y5wjsnzpkqw6hfax69cc7087q7k8l-pytest-check-hook/nix-support/setup-hook: line 23:  4676 Segmentation fault: 11     /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>

---
### `aarch64-darwin` (sandbox = true)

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
/nix/store/q6k9dw41xv7crrb6fjcy1w19jxzlrjcl-pytest-check-hook/nix-support/setup-hook: line 23:  3448 Segmentation fault: 11     /nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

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
/nix/store/qb8mlmvq6nvrbpj40hy8qlps0hgbxkhd-pytest-check-hook/nix-support/setup-hook: line 23:  3452 Segmentation fault: 11     /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>
