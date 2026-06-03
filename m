From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.graphite-web: 1.1.10-unstable-2025-02-24 -> 1.2.1-pre2
Date: Wed, 03 Jun 2026 00:27:19 +0000
Message-ID: <527340.c4608061396@nixpkgs.nixlore.dev>
In-Reply-To: <527340@nixpkgs.nixlore.dev>
References: <527340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340#issuecomment-4608061396
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527340`
Commit: [`bde06e9758f3f7284a371a4f09ff817c94ca31a9`](https://github.com/NixOS/nixpkgs/commit/bde06e9758f3f7284a371a4f09ff817c94ca31a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bde06e9758f3f7284a371a4f09ff817c94ca31a9..pull/527340/head))
Merge: [`631b133240ac7f1b61ab9a8a9b53e42510ca37b2`](https://github.com/NixOS/nixpkgs/commit/631b133240ac7f1b61ab9a8a9b53e42510ca37b2)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26855908462

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.graphite-web
- python314Packages.graphite-web

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.graphite-web
- python314Packages.graphite-web

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- python313Packages.graphite-web

  :white_check_mark: 1 package built:

- python314Packages.graphite-web

---

python313Packages.graphite-web
<pre>                &#x27;+v+&#x27;

9375:M 03 Jun 2026 00:26:18.119 # WARNING: The TCP backlog setting of 511 cannot be enforced because kern.ipc.somaxconn is set to the lower value of 128.
9375:M 03 Jun 2026 00:26:18.121 # Warning: Could not create server TCP listening socket *:6379: bind: Address already in use
9375:M 03 Jun 2026 00:26:18.121 # Failed listening on port 6379 (tcp), aborting.
Could not import graphite.local_settings, using defaults!
/nix/store/salvxb1yd40jnxkwvis7rqc5ybycqkv4-python3.13-graphite-web-1.2.1-pre2/lib/python3.13/site-packages/graphite/settings.py:360: UserWarning: SECRET_KEY is set to an unsafe default. This should be set in local_settings.py for better security
  warn(&#x27;SECRET_KEY is set to an unsafe default. This should be set in local_settings.py for better security&#x27;)
Found 944 test(s).
Creating test database for alias &#x27;default&#x27;...
System check identified no issues (0 silenced).
...............................x.............................................................................................................................................................................s......................................................................................................................................................................................................................................................................................................................................................................................................................sss.........................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 944 tests in 14.139s

OK (skipped=4, expected failures=1)
Destroying test database for alias &#x27;default&#x27;...
Removed temporary directory: /nix/build/nix-5206-3026794999/graphite-test-babt87su
/nix/build/nix-5206-3026794999/source
/nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin/setup: line 267: kill: (9375) - No such process</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- python314Packages.graphite-web

  :white_check_mark: 1 package built:

- python313Packages.graphite-web

---

python314Packages.graphite-web
<pre>                &#x27;+v+&#x27;

6090:M 03 Jun 2026 00:22:40.399 # WARNING: The TCP backlog setting of 511 cannot be enforced because kern.ipc.somaxconn is set to the lower value of 128.
6090:M 03 Jun 2026 00:22:40.400 # Warning: Could not create server TCP listening socket *:6379: bind: Address already in use
6090:M 03 Jun 2026 00:22:40.400 # Failed listening on port 6379 (tcp), aborting.
Could not import graphite.local_settings, using defaults!
/nix/store/497rqscba0g4s4fwajq4rhq95z7b4gr8-python3.14-graphite-web-1.2.1-pre2/lib/python3.14/site-packages/graphite/settings.py:360: UserWarning: SECRET_KEY is set to an unsafe default. This should be set in local_settings.py for better security
  warn(&#x27;SECRET_KEY is set to an unsafe default. This should be set in local_settings.py for better security&#x27;)
Found 944 test(s).
Creating test database for alias &#x27;default&#x27;...
System check identified no issues (0 silenced).
...............................x.............................................................................................................................................................................s......................................................................................................................................................................................................................................................................................................................................................................................................................sss.........................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 944 tests in 5.415s

OK (skipped=4, expected failures=1)
Destroying test database for alias &#x27;default&#x27;...
Removed temporary directory: /nix/build/nix-4491-1742889653/graphite-test-sijzmvjd
/nix/build/nix-4491-1742889653/source
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 267: kill: (6090) - No such process</pre>
