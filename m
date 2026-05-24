From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: 0.0.38 -> 0.0.40; add ddogfoodd to maintainers
Date: Sun, 24 May 2026 19:26:11 +0000
Message-ID: <523288.c4529738483@nixpkgs.nixlore.dev>
In-Reply-To: <523288@nixpkgs.nixlore.dev>
References: <523288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523288#issuecomment-4529738483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523288`
Commit: `7c7404af7bb383a869cc91c9fa7275dd46f0491c`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- nixos-test-driver
- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 3 packages built:

- python313Packages.ty
- python314Packages.ty
- ty

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- nixos-test-driver
- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 3 packages built:

- python313Packages.ty
- python314Packages.ty
- ty

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nixos-test-driver

  :white_check_mark: 3 packages built:

- python313Packages.ty
- python314Packages.ty
- ty

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nixos-test-driver

  :white_check_mark: 3 packages built:

- python313Packages.ty
- python314Packages.ty
- ty

---

nixos-test-driver
<pre>     |
info: type `list[socket | None]` is not assignable to protocol `Iterable[Never]`
info: └── protocol member `__iter__` is incompatible
info:     └── incompatible return types: `Iterator[socket | None]` is not assignable to `Iterator[Never]`
info:         └── protocol `Iterator[socket | None]` is not assignable to protocol `Iterator[Never]`
info:             └── protocol member `__next__` is incompatible
info:                 └── incompatible return types: `socket | None` is not assignable to `Never`
info:                     └── element `socket` of union `socket | None` is not assignable to `Never`
info:                         └── element `socket` of union `socket | None` is not assignable to `Never`
info:                             └── element `socket` of union `socket | None` is not assignable to `Never`
info: Function defined here
  --&gt; stdlib/select.pyi:51:5
   |
51 | def select(
   |     ^^^^^^
52 |     rlist: Iterable[_R], wlist: Iterable[_W], xlist: Iterable[_X], timeout: float | None = None, /
   |     ------------------- Parameter declared here
   |

Found 1 diagnostic</pre>

---

nixos-test-driver
<pre>     |
info: type `list[socket | None]` is not assignable to protocol `Iterable[Never]`
info: └── protocol member `__iter__` is incompatible
info:     └── incompatible return types: `Iterator[socket | None]` is not assignable to `Iterator[Never]`
info:         └── protocol `Iterator[socket | None]` is not assignable to protocol `Iterator[Never]`
info:             └── protocol member `__next__` is incompatible
info:                 └── incompatible return types: `socket | None` is not assignable to `Never`
info:                     └── element `socket` of union `socket | None` is not assignable to `Never`
info:                         └── element `socket` of union `socket | None` is not assignable to `Never`
info:                             └── element `socket` of union `socket | None` is not assignable to `Never`
info: Function defined here
  --&gt; stdlib/select.pyi:51:5
   |
51 | def select(
   |     ^^^^^^
52 |     rlist: Iterable[_R], wlist: Iterable[_W], xlist: Iterable[_X], timeout: float | None = None, /
   |     ------------------- Parameter declared here
   |

Found 1 diagnostic</pre>

---

nixos-test-driver
<pre>     |
info: type `list[socket | None]` is not assignable to protocol `Iterable[Never]`
info: └── protocol member `__iter__` is incompatible
info:     └── incompatible return types: `Iterator[socket | None]` is not assignable to `Iterator[Never]`
info:         └── protocol `Iterator[socket | None]` is not assignable to protocol `Iterator[Never]`
info:             └── protocol member `__next__` is incompatible
info:                 └── incompatible return types: `socket | None` is not assignable to `Never`
info:                     └── element `socket` of union `socket | None` is not assignable to `Never`
info:                         └── element `socket` of union `socket | None` is not assignable to `Never`
info:                             └── element `socket` of union `socket | None` is not assignable to `Never`
info: Function defined here
  --&gt; stdlib/select.pyi:51:5
   |
51 | def select(
   |     ^^^^^^
52 |     rlist: Iterable[_R], wlist: Iterable[_W], xlist: Iterable[_X], timeout: float | None = None, /
   |     ------------------- Parameter declared here
   |

Found 1 diagnostic</pre>

---

nixos-test-driver
<pre>     |
info: type `list[socket | None]` is not assignable to protocol `Iterable[Never]`
info: └── protocol member `__iter__` is incompatible
info:     └── incompatible return types: `Iterator[socket | None]` is not assignable to `Iterator[Never]`
info:         └── protocol `Iterator[socket | None]` is not assignable to protocol `Iterator[Never]`
info:             └── protocol member `__next__` is incompatible
info:                 └── incompatible return types: `socket | None` is not assignable to `Never`
info:                     └── element `socket` of union `socket | None` is not assignable to `Never`
info:                         └── element `socket` of union `socket | None` is not assignable to `Never`
info:                             └── element `socket` of union `socket | None` is not assignable to `Never`
info: Function defined here
  --&gt; stdlib/select.pyi:51:5
   |
51 | def select(
   |     ^^^^^^
52 |     rlist: Iterable[_R], wlist: Iterable[_W], xlist: Iterable[_X], timeout: float | None = None, /
   |     ------------------- Parameter declared here
   |

Found 1 diagnostic</pre>
