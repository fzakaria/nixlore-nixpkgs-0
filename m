From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nixpkgs-updaters-library: 3.0.0 -> 3.1.1
Date: Mon, 19 Jan 2026 19:23:50 +0000
Message-ID: <481733.c3769789160@nixpkgs.nixlore.dev>
In-Reply-To: <481733@nixpkgs.nixlore.dev>
References: <481733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481733#issuecomment-3769789160
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481733`
Commit: `f741a481f31fe9325cb412450be2c1d066f73e43`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

---

Error logs: `x86_64-linux`

python313Packages.nixpkgs-updaters-library
<pre>tests/fetchers/github/test_rest.py .....                                 [ 25%]
tests/fetchers/test_nix_prefetch_git.py ............                     [ 34%]
tests/fetchers/test_nix_prefetch_url.py .............                    [ 45%]
tests/fetchers/test_nurl.py ...................................          [ 73%]
tests/inputs/test_csv.py ..                                              [ 75%]
tests/test_models.py ..                                                  [ 77%]
tests/test_nupd_base.py ..F.....                                         [ 83%]
tests/test_utils.py ....................                                 [100%]

=================================== FAILURES ===================================
__________________________ test_update_cmd_everything __________________________
tests/test_nupd_base.py:182: in test_update_cmd_everything
    await Nupd().update_cmd(entry_ids=None)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
=========================== short test summary info ============================
FAILED tests/test_nupd_base.py::test_update_cmd_everything - TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
======================== 1 failed, 122 passed in 0.58s =========================
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x7ffff4135940&gt;</pre>

---

Error logs: `aarch64-linux`

python313Packages.nixpkgs-updaters-library
<pre>tests/fetchers/github/test_rest.py .....                                 [ 25%]
tests/fetchers/test_nix_prefetch_git.py ............                     [ 34%]
tests/fetchers/test_nix_prefetch_url.py .............                    [ 45%]
tests/fetchers/test_nurl.py ...................................          [ 73%]
tests/inputs/test_csv.py ..                                              [ 75%]
tests/test_models.py ..                                                  [ 77%]
tests/test_nupd_base.py ..F.....                                         [ 83%]
tests/test_utils.py ....................                                 [100%]

=================================== FAILURES ===================================
__________________________ test_update_cmd_everything __________________________
tests/test_nupd_base.py:182: in test_update_cmd_everything
    await Nupd().update_cmd(entry_ids=None)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
=========================== short test summary info ============================
FAILED tests/test_nupd_base.py::test_update_cmd_everything - TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
======================== 1 failed, 122 passed in 0.60s =========================
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0xfffff37dd940&gt;</pre>

---

Error logs: `x86_64-darwin`

python313Packages.nixpkgs-updaters-library
<pre>tests/fetchers/github/test_rest.py .....                                 [ 25%]
tests/fetchers/test_nix_prefetch_git.py ............                     [ 34%]
tests/fetchers/test_nix_prefetch_url.py .............                    [ 45%]
tests/fetchers/test_nurl.py ...................................          [ 73%]
tests/inputs/test_csv.py ..                                              [ 75%]
tests/test_models.py ..                                                  [ 77%]
tests/test_nupd_base.py ..F.....                                         [ 83%]
tests/test_utils.py ....................                                 [100%]

=================================== FAILURES ===================================
__________________________ test_update_cmd_everything __________________________
tests/test_nupd_base.py:182: in test_update_cmd_everything
    await Nupd().update_cmd(entry_ids=None)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
=========================== short test summary info ============================
FAILED tests/test_nupd_base.py::test_update_cmd_everything - TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
======================== 1 failed, 122 passed in 1.04s =========================
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x111d44590&gt;</pre>

---

Error logs: `aarch64-darwin`

python313Packages.nixpkgs-updaters-library
<pre>tests/fetchers/github/test_rest.py .....                                 [ 25%]
tests/fetchers/test_nix_prefetch_git.py ............                     [ 34%]
tests/fetchers/test_nix_prefetch_url.py .............                    [ 45%]
tests/fetchers/test_nurl.py ...................................          [ 73%]
tests/inputs/test_csv.py ..                                              [ 75%]
tests/test_models.py ..                                                  [ 77%]
tests/test_nupd_base.py ..F.....                                         [ 83%]
tests/test_utils.py ....................                                 [100%]

=================================== FAILURES ===================================
__________________________ test_update_cmd_everything __________________________
tests/test_nupd_base.py:182: in test_update_cmd_everything
    await Nupd().update_cmd(entry_ids=None)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
=========================== short test summary info ============================
FAILED tests/test_nupd_base.py::test_update_cmd_everything - TypeError: Nupd.update_cmd() got an unexpected keyword argument &#x27;entry_ids&#x27;
======================== 1 failed, 122 passed in 0.27s =========================
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x107e7c6e0&gt;</pre>
