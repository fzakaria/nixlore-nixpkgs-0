From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachier: unbreak
Date: Tue, 26 Aug 2025 02:06:47 +0000
Message-ID: <436852.c3222313674@nixpkgs.nixlore.dev>
In-Reply-To: <436852@nixpkgs.nixlore.dev>
References: <436852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436852#issuecomment-3222313674
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436852`
Commit: `de54227ba194d3d06c54d897d6d2f0b57df0d05e`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.cachier
- python312Packages.cachier.dist
- python313Packages.cachier
- python313Packages.cachier.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.cachier
- python312Packages.cachier.dist
- python313Packages.cachier
- python313Packages.cachier.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cachier
- python312Packages.cachier.dist

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python313Packages.cachier.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cachier
- python312Packages.cachier.dist

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python313Packages.cachier.dist

---

Error logs: `x86_64-darwin`

python312Packages.cachier
<pre>ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/hqrh8g2nz70m82pmclpp99w96njlvni2-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-0/tmp.GhgH4R9ngB/.cachier/', is_recursive=True> - it is already scheduled
ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/hqrh8g2nz70m82pmclpp99w96njlvni2-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-0/tmp.GhgH4R9ngB/.cachier/', is_recursive=True> - it is already scheduled
ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/hqrh8g2nz70m82pmclpp99w96njlvni2-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-0/tmp.GhgH4R9ngB/.cachier/', is_recursive=True> - it is already scheduled
=========================== short test summary info ============================
SKIPPED [1] tests/test_redis_core.py:185: Redis not available
FAILED tests/test_pickle_core.py::test_bad_cache_file[False] - assert False is not False
FAILED tests/test_pickle_core.py::test_delete_cache_file[False] - assert False is not False
====== 2 failed, 91 passed, 1 skipped, 37 deselected in 317.66s (0:05:17) ======</pre>

---

Error logs: `aarch64-darwin`

python312Packages.cachier
<pre>ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/pnn44mz2p86vql7909jkbkykfznwyw4r-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-1/tmp.acf0KM2jGs/.cachier/', is_recursive=True> - it is already scheduled
ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/pnn44mz2p86vql7909jkbkykfznwyw4r-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-1/tmp.acf0KM2jGs/.cachier/', is_recursive=True> - it is already scheduled
ERROR    fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
Traceback (most recent call last):
  File "/nix/store/pnn44mz2p86vql7909jkbkykfznwyw4r-python3.12-watchdog-6.0.0/lib/python3.12/site-packages/watchdog/observers/fsevents.py", line 307, in run
    _fsevents.add_watch(self, self.watch, self.events_callback, self.pathnames)
RuntimeError: Cannot add watch <ObservedWatch: path='/private/tmp/nix-build-python3.12-cachier-4.1.0.drv-1/tmp.acf0KM2jGs/.cachier/', is_recursive=True> - it is already scheduled
=========================== short test summary info ============================
SKIPPED [1] tests/test_redis_core.py:185: Redis not available
FAILED tests/test_pickle_core.py::test_bad_cache_file[False] - assert False is not False
FAILED tests/test_pickle_core.py::test_delete_cache_file[False] - assert False is not False
====== 2 failed, 91 passed, 1 skipped, 37 deselected in 317.31s (0:05:17) ======</pre>
