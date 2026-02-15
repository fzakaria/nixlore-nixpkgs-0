From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qcs-api-client-common: 0.11.8 -> 0.15.0
Date: Sun, 15 Feb 2026 18:48:02 +0000
Message-ID: <489639.c3904988134@nixpkgs.nixlore.dev>
In-Reply-To: <489639@nixpkgs.nixlore.dev>
References: <489639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489639#issuecomment-3904988134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489639`
Commit: `754bffa5be6faa28110295f26db3e6cc39e617e4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.qcs-api-client-common
- python314Packages.qcs-api-client-common.dist

  :white_check_mark: 2 packages built:

- python313Packages.qcs-api-client-common
- python313Packages.qcs-api-client-common.dist

---

Error logs: `x86_64-linux`

python314Packages.qcs-api-client-common
<pre>_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = &lt;asyncio.unix_events._UnixDefaultEventLoopPolicy object at 0x7ffff371c440&gt;

    def get_event_loop(self):
        &quot;&quot;&quot;Get the event loop for the current context.

        Returns an instance of EventLoop or raises an exception.
        &quot;&quot;&quot;
        if self._local._loop is None:
&gt;           raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                               % threading.current_thread().name)
E           RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.

/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/asyncio/events.py:715: RuntimeError
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
ERROR tests_py/test_grpc.py::test_refresh_interceptor - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
========================= 11 passed, 1 error in 0.50s ==========================</pre>
