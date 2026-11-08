From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelfmark: 1.4.0 -> 1.6.1
Date: Sun, 08 Nov 2026 01:01:47 +0000
Message-ID: <584751.c6715371496@nixpkgs.nixlore.dev>
In-Reply-To: <584751@nixpkgs.nixlore.dev>
References: <584751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584751#issuecomment-6715371496
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584751 --tests`
Commit: `3ca8f34defe67744e526218e075d014d7107a62f`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- shelfmark.tests.shelfmark

  :white_check_mark: 1 package built:

- shelfmark

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- shelfmark.tests.shelfmark

  :white_check_mark: 1 package built:

- shelfmark

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- shelfmark
- shelfmark.tests.shelfmark

---

shelfmark.tests.shelfmark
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
