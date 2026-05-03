From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: 2.1.3 -> 2.5.1; upstream fixes for tests using hardcoded /tmp/ paths
Date: Sun, 03 May 2026 03:52:09 +0000
Message-ID: <502188.c4365336838@nixpkgs.nixlore.dev>
In-Reply-To: <502188@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188#issuecomment-4365336838
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502188`
Commit: `b19e9f48d4d50f55e04e3a70968113fadf4ae27d`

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
    File &quot;/nix/store/dgr0qk6qxmh4ssxvl83hz1pcmz8a4iww-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/dgr0qk6qxmh4ssxvl83hz1pcmz8a4iww-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/dgr0qk6qxmh4ssxvl83hz1pcmz8a4iww-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.53s ====================</pre>
