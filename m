From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix-cli: 3.5.3 -> 3.6.2
Date: Sat, 20 Dec 2025 20:00:00 +0000
Message-ID: <471167.c3678073066@nixpkgs.nixlore.dev>
In-Reply-To: <471167@nixpkgs.nixlore.dev>
References: <471167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471167#issuecomment-3678073066
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471167`
Commit: [`8314b887a972ae65cea03659e25b577a65c78cab`](https://github.com/NixOS/nixpkgs/commit/8314b887a972ae65cea03659e25b577a65c78cab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8314b887a972ae65cea03659e25b577a65c78cab..pull/471167/head))
Merge: [`479c21e104dff17c69afc65403697f6b2f4d89aa`](https://github.com/NixOS/nixpkgs/commit/479c21e104dff17c69afc65403697f6b2f4d89aa)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/20399267272

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zabbix-cli
- zabbix-cli.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zabbix-cli
- zabbix-cli.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zabbix-cli
- zabbix-cli.dist

---

Error logs: `x86_64-darwin`

zabbix-cli
<pre>ERROR tests/pyzabbix/test_client.py::test_client_auth_method[5.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[5.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.4.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[7.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[7.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[token] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[token (empty string)] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[sessionid] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[sessionid (empty string)] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_auth_token_env] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_auth_token_config] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_session_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_env] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_config] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_legacy_auth_token_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_prompt] - SystemExit: 1
= 20 failed, 300 passed, 1 deselected, 6 xfailed, 1470 warnings, 19 errors in 9.27s =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zabbix-cli
- zabbix-cli.dist

---

Error logs: `aarch64-darwin`

zabbix-cli
<pre>ERROR tests/pyzabbix/test_client.py::test_client_auth_method[5.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[5.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[6.4.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[7.0.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_auth_method[7.2.0] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[token] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[token (empty string)] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[sessionid] - SystemExit: 1
ERROR tests/pyzabbix/test_client.py::test_client_logout[sessionid (empty string)] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_auth_token_env] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_auth_token_config] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_session_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_env] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_config] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_legacy_auth_token_file] - SystemExit: 1
ERROR tests/test_auth.py::test_authenticator_login_with_any[expect_password_prompt] - SystemExit: 1
= 20 failed, 300 passed, 1 deselected, 6 xfailed, 1470 warnings, 19 errors in 3.74s =</pre>
