From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: 2.1.3 -> 2.5.1; upstream fixes for tests using hardcoded /tmp/ paths
Date: Mon, 23 Mar 2026 11:05:52 +0000
Message-ID: <502188.c4109780943@nixpkgs.nixlore.dev>
In-Reply-To: <502188@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188#issuecomment-4109780943
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502188`
Commit: `8fad7fcd7138c7dd1b21ed23ef7a7ed449ee98ff`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- borgmatic
- borgmatic.dist
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- borgmatic
- borgmatic.dist
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 2 packages built:

- borgmatic
- borgmatic.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- borgmatic
- borgmatic.dist
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---

Error logs: `x86_64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/6z5y0ss74vsz5pyasqp6rk44rhgrqjba-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/6z5y0ss74vsz5pyasqp6rk44rhgrqjba-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/6z5y0ss74vsz5pyasqp6rk44rhgrqjba-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 3.00s ====================</pre>
