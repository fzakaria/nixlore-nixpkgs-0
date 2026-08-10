From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant-custom-components.homematicip_local: 2.9.0 -> 2.9.1
Date: Mon, 10 Aug 2026 23:49:53 +0000
Message-ID: <551262.c5247352412@nixpkgs.nixlore.dev>
In-Reply-To: <551262@nixpkgs.nixlore.dev>
References: <551262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551262#issuecomment-5247352412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551262`
Commit: `02dc4e454fe19f1fd86d36d910ecd14ad08a8155`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- home-assistant-custom-components.homematicip_local
- python313Packages.aiohomematic-test-support
- python313Packages.openccu-loom-types
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.aiohomematic-test-support
- python314Packages.openccu-loom-client
- python314Packages.openccu-loom-types

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.openccu-loom-client

  :white_check_mark: 4 packages built:

- python313Packages.aiohomematic-test-support
- python313Packages.openccu-loom-types
- python314Packages.aiohomematic-test-support
- python314Packages.openccu-loom-types

---

python314Packages.aiohomematic
<pre>                        sock.setsockopt(socket.IPPROTO_IPV6,
                                        socket.IPV6_V6ONLY,
                                        True)
                    try:
                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted

/nix/store/i9q7np6h9bwa3ps6937lpwarkqw0izbf-python3-3.14.6/lib/python3.14/asyncio/base_events.py:1637: PermissionError</pre>
