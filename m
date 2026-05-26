From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-health-check: 3.20.8 -> 4.4.1; add optional-dependencies
Date: Tue, 26 May 2026 01:33:38 +0000
Message-ID: <511899.c4538876974@nixpkgs.nixlore.dev>
In-Reply-To: <511899@nixpkgs.nixlore.dev>
References: <511899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511899#issuecomment-4538876974
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511899`
Commit: `1d2356a95819b38acfe22e47ee27defd1f2f676e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-health-check
- python314Packages.django-health-check

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-health-check
- python314Packages.django-health-check

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.django-health-check
- python314Packages.django-health-check

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.django-health-check
- python314Packages.django-health-check

---

python313Packages.django-health-check
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__success - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_host - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_proto - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_forwarded_proto_is_https - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_0 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_2 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_400_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__unexpected_http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__timeout_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_addrport_from_env - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__html_flag_uses_http_server - PermissionError: [Errno 1] Operation not permitted
========== 160 passed, 24 skipped, 15 deselected, 12 errors in 7.76s ===========</pre>

python314Packages.django-health-check
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__success - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_host - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_proto - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_forwarded_proto_is_https - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_0 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_2 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_400_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__unexpected_http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__timeout_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_addrport_from_env - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__html_flag_uses_http_server - PermissionError: [Errno 1] Operation not permitted
========== 160 passed, 24 skipped, 15 deselected, 12 errors in 7.95s ===========</pre>

---

python313Packages.django-health-check
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__success - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_host - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_proto - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_forwarded_proto_is_https - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_0 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_2 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_400_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__unexpected_http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__timeout_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_addrport_from_env - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__html_flag_uses_http_server - PermissionError: [Errno 1] Operation not permitted
========== 160 passed, 24 skipped, 15 deselected, 12 errors in 7.06s ===========</pre>

python314Packages.django-health-check
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__success - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_host - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__forwarded_proto - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_forwarded_proto_is_https - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_0 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__verbosity_level_2 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__http_400_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__unexpected_http_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__timeout_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__default_addrport_from_env - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_management.py::TestHealthCheckCommand::test_handle__html_flag_uses_http_server - PermissionError: [Errno 1] Operation not permitted
========== 160 passed, 24 skipped, 15 deselected, 12 errors in 7.38s ===========</pre>
