From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rosdistro: init at 1.0.1
Date: Fri, 28 Nov 2025 08:43:50 +0000
Message-ID: <465878.c3588399471@nixpkgs.nixlore.dev>
In-Reply-To: <465878@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878#issuecomment-3588399471
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465878`
Commit: [`4591cb2347af389e6e656a81bd9939e3c663f56e`](https://github.com/NixOS/nixpkgs/commit/4591cb2347af389e6e656a81bd9939e3c663f56e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4591cb2347af389e6e656a81bd9939e3c663f56e..pull/465878/head))
Merge: [`130945329ae24946d251318778d6298c1f4a0a19`](https://github.com/NixOS/nixpkgs/commit/130945329ae24946d251318778d6298c1f4a0a19)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/19758400300

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/g2k6f0q0yw3sfmc85bakmwdf4psjas6y-python3.12-rosdistro-1.0.1 \
  /nix/store/6nw82z6r20i9pdrprckbdxh7pn6k695n-python3.12-rosdistro-1.0.1-dist \
  /nix/store/81dyj3s4pkc95s8s71kmnjm6wb41yr8n-python3.13-rosdistro-1.0.1 \
  /nix/store/w083rgcygflixmg5icwwrk6j4h9k5v4r-python3.13-rosdistro-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/4g38gbr5ja2xggzmh9kkfnrjp549mq52-python3.12-rosdistro-1.0.1 \
  /nix/store/hrcf9by3dfmvhxa6xpylmxgkl38mnnrx-python3.12-rosdistro-1.0.1-dist \
  /nix/store/45llpmy775mx7kkh2vlx7djl39i01hwh-python3.13-rosdistro-1.0.1 \
  /nix/store/jd9hj2m220si1p3lp67rkhyvkzp4fiv3-python3.13-rosdistro-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---

Error logs: `x86_64-darwin`

python312Packages.rosdistro
<pre>  File &quot;&lt;frozen runpy&gt;&quot;, line 198, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1314, in &lt;module&gt;
    test(
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1261, in test
    with ServerClass(addr, HandlerClass) as httpd:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/socketserver.py&quot;, line 457, in __init__
    self.server_bind()
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1308, in server_bind
    return super().server_bind()
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 136, in server_bind
    socketserver.TCPServer.server_bind(self)
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/socketserver.py&quot;, line 478, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted
=========================== short test summary info ============================
FAILED test/test_index.py::test_get_index_from_http_with_query_parameters - urllib.error.URLError: &lt;urlopen error &lt;urlopen error [Errno 8] nodename nor...
========================= 1 failed, 26 passed in 2.08s =========================</pre>

python313Packages.rosdistro
<pre>    ^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 1270, in test
    with ServerClass(addr, HandlerClass) as httpd:
         ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/socketserver.py&quot;, line 457, in __init__
    self.server_bind()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 1317, in server_bind
    return super().server_bind()
           ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 136, in server_bind
    socketserver.TCPServer.server_bind(self)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/socketserver.py&quot;, line 478, in server_bind
    self.socket.bind(self.server_address)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=========================== short test summary info ============================
FAILED test/test_index.py::test_get_index_from_http_with_query_parameters - urllib.error.URLError: &lt;urlopen error &lt;urlopen error [Errno 8] nodename nor...
========================= 1 failed, 26 passed in 1.96s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---

Error logs: `aarch64-darwin`

python312Packages.rosdistro
<pre>  File &quot;&lt;frozen runpy&gt;&quot;, line 198, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1314, in &lt;module&gt;
    test(
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1261, in test
    with ServerClass(addr, HandlerClass) as httpd:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/socketserver.py&quot;, line 457, in __init__
    self.server_bind()
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 1308, in server_bind
    return super().server_bind()
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/http/server.py&quot;, line 136, in server_bind
    socketserver.TCPServer.server_bind(self)
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/socketserver.py&quot;, line 478, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted
=========================== short test summary info ============================
FAILED test/test_index.py::test_get_index_from_http_with_query_parameters - urllib.error.URLError: &lt;urlopen error &lt;urlopen error [Errno 8] nodename nor...
========================= 1 failed, 26 passed in 1.08s =========================</pre>

python313Packages.rosdistro
<pre>    ^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 1270, in test
    with ServerClass(addr, HandlerClass) as httpd:
         ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/socketserver.py&quot;, line 457, in __init__
    self.server_bind()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 1317, in server_bind
    return super().server_bind()
           ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/http/server.py&quot;, line 136, in server_bind
    socketserver.TCPServer.server_bind(self)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/socketserver.py&quot;, line 478, in server_bind
    self.socket.bind(self.server_address)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=========================== short test summary info ============================
FAILED test/test_index.py::test_get_index_from_http_with_query_parameters - urllib.error.URLError: &lt;urlopen error &lt;urlopen error [Errno 8] nodename nor...
========================= 1 failed, 26 passed in 1.08s =========================</pre>
