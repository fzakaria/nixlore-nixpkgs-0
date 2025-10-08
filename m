From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 2.0.7 -> 2.0.9
Date: Wed, 08 Oct 2025 11:25:24 +0000
Message-ID: <449677.c3381073665@nixpkgs.nixlore.dev>
In-Reply-To: <449677@nixpkgs.nixlore.dev>
References: <449677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449677#issuecomment-3381073665
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449677`
Commit: [`95ead6d497513f80646da927d1d86390ade713ed`](https://github.com/NixOS/nixpkgs/commit/95ead6d497513f80646da927d1d86390ade713ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/95ead6d497513f80646da927d1d86390ade713ed..pull/449677/head))
Merge: [`f129962e406289ce1ecb61a3d4358466774d9eb0`](https://github.com/NixOS/nixpkgs/commit/f129962e406289ce1ecb61a3d4358466774d9eb0)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341470745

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
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 2 packages built:

- borgmatic
- borgmatic.dist

---

Error logs: `x86_64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/cskqxabladpc7pszcnaw2lnn7zl3bmr7-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/cskqxabladpc7pszcnaw2lnn7zl3bmr7-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/cskqxabladpc7pszcnaw2lnn7zl3bmr7-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 2.15s ====================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 2 packages built:

- borgmatic
- borgmatic.dist

---

Error logs: `aarch64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/ag4937jfr3gy3i8dxr28w0vdg1a3av5b-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/ag4937jfr3gy3i8dxr28w0vdg1a3av5b-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/ag4937jfr3gy3i8dxr28w0vdg1a3av5b-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.36s ====================</pre>
