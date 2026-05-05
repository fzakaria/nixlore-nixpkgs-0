From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-borgmatic-exporter: 0.4.0 -> 0.5.0
Date: Tue, 05 May 2026 18:14:08 +0000
Message-ID: <516963.c4381840268@nixpkgs.nixlore.dev>
In-Reply-To: <516963@nixpkgs.nixlore.dev>
References: <516963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516963#issuecomment-4381840268
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516963`
Commit: [`b73e29067ed1344c0ba4722f8d33023a156c3b68`](https://github.com/NixOS/nixpkgs/commit/b73e29067ed1344c0ba4722f8d33023a156c3b68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b73e29067ed1344c0ba4722f8d33023a156c3b68..pull/516963/head))
Merge: [`2505ae28b3725d90d82f5b97015e1d0a73b53915`](https://github.com/NixOS/nixpkgs/commit/2505ae28b3725d90d82f5b97015e1d0a73b53915)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25393679519

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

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
=================== 1 failed, 26 passed, 1 warning in 5.78s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

---

Error logs: `aarch64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/53j7cw8falqz9avad5ni67wsk87fvr2n-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/53j7cw8falqz9avad5ni67wsk87fvr2n-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/53j7cw8falqz9avad5ni67wsk87fvr2n-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.65s ====================</pre>
