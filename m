From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydle: init at 1.1.0
Date: Tue, 29 Jul 2025 13:21:16 +0000
Message-ID: <429343.c3132519004@nixpkgs.nixlore.dev>
In-Reply-To: <429343@nixpkgs.nixlore.dev>
References: <429343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429343#issuecomment-3132519004
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429343`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16597198337

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pydle
- python312Packages.pydle.dist
- python313Packages.pydle
- python313Packages.pydle.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pydle
- python312Packages.pydle.dist
- python313Packages.pydle
- python313Packages.pydle.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pydle
- python312Packages.pydle.dist
- python313Packages.pydle
- python313Packages.pydle.dist

---

Error logs: `x86_64-darwin`

python312Packages.pydle
<pre>        all the necessary arguments for creating a socket connected to that service.
        host is a domain name, a string representation of an IPv4/v6 address or
        None. port is a string service name such as 'http', a numeric port number or
        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        """
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
>       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/lib/python3.12/socket.py:978: gaierror
=========================== short test summary info ============================
ERROR tests/test_socket.py::test_socket_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
========================= 52 passed, 1 error in 0.73s ==========================</pre>

python313Packages.pydle
<pre>        all the necessary arguments for creating a socket connected to that service.
        host is a domain name, a string representation of an IPv4/v6 address or
        None. port is a string service name such as 'http', a numeric port number or
        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        """
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
>       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/socket.py:977: gaierror
=========================== short test summary info ============================
ERROR tests/test_socket.py::test_socket_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
========================= 52 passed, 1 error in 0.49s ==========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pydle
- python312Packages.pydle.dist
- python313Packages.pydle
- python313Packages.pydle.dist

---

Error logs: `aarch64-darwin`

python312Packages.pydle
<pre>        all the necessary arguments for creating a socket connected to that service.
        host is a domain name, a string representation of an IPv4/v6 address or
        None. port is a string service name such as 'http', a numeric port number or
        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        """
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
>       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/socket.py:978: gaierror
=========================== short test summary info ============================
ERROR tests/test_socket.py::test_socket_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
========================= 52 passed, 1 error in 0.24s ==========================</pre>

python313Packages.pydle
<pre>        all the necessary arguments for creating a socket connected to that service.
        host is a domain name, a string representation of an IPv4/v6 address or
        None. port is a string service name such as 'http', a numeric port number or
        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        """
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
>       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/socket.py:977: gaierror
=========================== short test summary info ============================
ERROR tests/test_socket.py::test_socket_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
========================= 52 passed, 1 error in 0.20s ==========================</pre>
