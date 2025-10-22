From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bat-extras: 2024.08.24 -> 2024.08.24-unstable-2025-02-22
Date: Wed, 22 Oct 2025 13:12:03 +0000
Message-ID: <454542.c3432303345@nixpkgs.nixlore.dev>
In-Reply-To: <454542@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542#issuecomment-3432303345
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Old eval

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454542`
Commit: `32999f78a6084a92a09e1bdfa3d235f9a25d87be`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bat-extras.batpipe

  :white_check_mark: 6 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bat-extras.batpipe

  :white_check_mark: 6 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- bat-extras.batpipe

  :white_check_mark: 6 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bat-extras.batpipe

  :white_check_mark: 6 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat

---

Error logs: `x86_64-linux`

bat-extras.batpipe
<pre>[SKIP] batpipe_term_width   :: bat-extras does not support &#x27;--theme&#x27; flag
[PASS] detected_bash_shell  :: 83 ms
[FAIL] detected_fish_shell  :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      173: ps: command not found
 .... |    2 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      187: ps: command not found
[FAIL] detected_nu_shell    :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      173: ps: command not found
 .... |    2 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      187: ps: command not found
[PASS] viewer_gzip          :: 112 ms

Totals:
    PASS: 2 / 5
    FAIL: 2 / 5
    SKIP: 1 / 5</pre>

---

Error logs: `aarch64-linux`

bat-extras.batpipe
<pre>[SKIP] batpipe_term_width   :: bat-extras does not support &#x27;--theme&#x27; flag
[PASS] detected_bash_shell  :: 52 ms
[FAIL] detected_fish_shell  :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      173: ps: command not found
 .... |    2 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      187: ps: command not found
[FAIL] detected_nu_shell    :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      173: ps: command not found
 .... |    2 /build/bat-extras-2024.08.24-unstable-2025-02-22/bin/batpipe: line
 .... |      187: ps: command not found
[PASS] viewer_gzip          :: 86 ms

Totals:
    PASS: 2 / 5
    FAIL: 2 / 5
    SKIP: 1 / 5</pre>

---

Error logs: `x86_64-darwin`

bat-extras.batpipe
<pre>[FAIL] detected_fish_shell  :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 fish: /etc/profile: Operation not permitted
 .... |    2 /nix/var/nix/builds/nix-68329-1965581673/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 173: ps: command not found
 .... |    3 /nix/var/nix/builds/nix-68329-1965581673/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 187: ps: command not found
[FAIL] detected_nu_shell    :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 nu: /etc/profile: Operation not permitted
 .... |    2 /nix/var/nix/builds/nix-68329-1965581673/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 173: ps: command not found
 .... |    3 /nix/var/nix/builds/nix-68329-1965581673/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 187: ps: command not found
[PASS] viewer_gzip          :: 1307 ms

Totals:
    PASS: 2 / 5
    FAIL: 2 / 5
    SKIP: 1 / 5</pre>

---

Error logs: `aarch64-darwin`

bat-extras.batpipe
<pre>[FAIL] detected_fish_shell  :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 fish: /etc/profile: Operation not permitted
 .... |    2 /nix/var/nix/builds/nix-68326-2974819840/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 173: ps: command not found
 .... |    3 /nix/var/nix/builds/nix-68326-2974819840/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 187: ps: command not found
[FAIL] detected_nu_shell    :: Detected wrong shell when checking parent process args.
 .... STDERR:
 .... |    1 nu: /etc/profile: Operation not permitted
 .... |    2 /nix/var/nix/builds/nix-68326-2974819840/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 173: ps: command not found
 .... |    3 /nix/var/nix/builds/nix-68326-2974819840/bat-extras-2024.08.24-unst
 .... |      able-2025-02-22/bin/batpipe: line 187: ps: command not found
[PASS] viewer_gzip          :: 950 ms

Totals:
    PASS: 2 / 5
    FAIL: 2 / 5
    SKIP: 1 / 5</pre>
