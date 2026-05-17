From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boring: 0.11.7 -> 0.13.0
Date: Sun, 17 May 2026 01:04:18 +0000
Message-ID: <516657.c4468713085@nixpkgs.nixlore.dev>
In-Reply-To: <516657@nixpkgs.nixlore.dev>
References: <516657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516657#issuecomment-4468713085
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516657 --additional-package boring.passthru.tests`
Commit: `d2766a01bd0cf159d57d816f4bcc0729e4054389`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- boring.passthru.tests.version

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-linux`

  :x: 1 package failed to build:

- boring.passthru.tests.version

  :white_check_mark: 1 package built:

- boring

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- boring.passthru.tests.version

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- boring.passthru.tests.version

  :white_check_mark: 1 package built:

- boring

---

Error logs: `x86_64-linux`

boring.passthru.tests.version
<pre>Version string &#x27;boring 0.13.0&#x27; not found!
The output was:
boring snapshot</pre>

---

Error logs: `aarch64-linux`

boring.passthru.tests.version
<pre>lsof: WARNING: can&#x27;t stat() tracefs file system /sys/kernel/debug/tracing
      Output information may be incomplete.
Version string &#x27;boring 0.13.0&#x27; not found!
The output was:
boring snapshot</pre>

---

Error logs: `x86_64-darwin`

boring.passthru.tests.version
<pre>Version string &#x27;boring 0.13.0&#x27; not found!
The output was:
boring snapshot</pre>

---

Error logs: `aarch64-darwin`

boring.passthru.tests.version
<pre>Version string &#x27;boring 0.13.0&#x27; not found!
The output was:
boring snapshot</pre>
