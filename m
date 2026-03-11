From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Wed, 11 Mar 2026 17:31:13 +0000
Message-ID: <498641.c4040890640@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#issuecomment-4040890640
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498641`
Commit: [`8b94ffacd1d18cd1fd4e78aeb4ce9cfd8f6b38ec`](https://github.com/NixOS/nixpkgs/commit/8b94ffacd1d18cd1fd4e78aeb4ce9cfd8f6b38ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b94ffacd1d18cd1fd4e78aeb4ce9cfd8f6b38ec..pull/498641/head))
Merge: [`eb188dfb7d2a3291c6b4698bdeeef429be2c5dbb`](https://github.com/NixOS/nixpkgs/commit/eb188dfb7d2a3291c6b4698bdeeef429be2c5dbb)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/22963475705

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 19 packages failed to build:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- swh

  :white_check_mark: 20 packages built:

- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist

---

Error logs: `aarch64-darwin`

python313Packages.swh-journal
<pre>  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, confluent_kafka.cimpl, msgpack._cmsgpack (total: 5)
/nix/store/6796m32bwafjl2216vq871jfdh63yjdv-pytest-check-hook/nix-support/setup-hook: line 23:  9279 Segmentation fault: 11     /nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
