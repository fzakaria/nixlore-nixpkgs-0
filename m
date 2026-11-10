From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.25.0 -> 0.26.0
Date: Tue, 10 Nov 2026 00:30:47 +0000
Message-ID: <585172.c6755346954@nixpkgs.nixlore.dev>
In-Reply-To: <585172@nixpkgs.nixlore.dev>
References: <585172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585172#issuecomment-6755346954
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585172 --tests`
Commit: `23c3e8223a792fd9507c79170af0fcc97f94de10`

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---
### `aarch64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ramalama.tests.podman

  :white_check_mark: 3 tests built:

- ramalama.tests.mlx
- ramalama.tests.nocontainer
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---

ramalama.tests.podman
<pre>    ^
  File &quot;/nix/store/ywp6z07crwniizlk1f3h0c924why415k-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 492, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ywp6z07crwniizlk1f3h0c924why415k-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 991, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ywp6z07crwniizlk1f3h0c924why415k-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1284, in _execute
    output = base64.b64decode(self._next_newline_closed_block_from_shell())
                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/ywp6z07crwniizlk1f3h0c924why415k-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1200, in _next_newline_closed_block_from_shell
    chunk = self.shell.recv(4096)
BlockingIOError: [Errno 35] Resource temporarily unavailable</pre>
