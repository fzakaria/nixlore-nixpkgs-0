From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.84 -> 0.0.85
Date: Wed, 07 Oct 2026 15:26:48 +0000
Message-ID: <571176.c6041070741@nixpkgs.nixlore.dev>
In-Reply-To: <571176@nixpkgs.nixlore.dev>
References: <571176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571176#issuecomment-6041070741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571176`
Commit: `5baa0d0508715f8187b94e2798645400d4933ec8`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- nixosTests.simple-vm
- tests.testers.nixosTest-example
- nixosTests.simple-container
- tests.testers.lycheeLinkCheck.network

  ✅ 4 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- nixos-test-driver
- nixosTests.simple-container
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network

  ✅ 4 packages built:

- python314Packages.ty
- ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- nixos-test-driver

  ✅ 4 packages built:

- vscode-extensions.astral-sh.ty
- python314Packages.ty
- ty
- python313Packages.ty

---

nixos-test-driver
<pre>
warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:257:6
    |
257 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:383:6
    |
383 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:388:6
    |
388 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

Found 11 diagnostics</pre>

---

nixos-test-driver
<pre>
warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:257:6
    |
257 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:383:6
    |
383 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:388:6
    |
388 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

Found 11 diagnostics</pre>

---

nixos-test-driver
<pre>
warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:257:6
    |
257 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:383:6
    |
383 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

warning[deprecated]: The overload of `contextmanager` is deprecated
   --&gt; test_driver/logger.py:388:6
    |
388 |     @contextmanager
    |      ^^^^^^^^^^^^^^ Annotating the return type as `-&gt; Iterator[Foo]` with `@contextmanager` is deprecated. Use `-&gt; Generator[Foo]` instead.

Found 11 diagnostics</pre>
