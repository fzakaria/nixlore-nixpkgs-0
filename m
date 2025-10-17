From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix-cli: 3.5.2 -> 3.5.3
Date: Fri, 17 Oct 2025 09:23:25 +0000
Message-ID: <452538.c3414609116@nixpkgs.nixlore.dev>
In-Reply-To: <452538@nixpkgs.nixlore.dev>
References: <452538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452538#issuecomment-3414609116
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452538`
Commit: [`8269c09329ef2ffce89312c6f480b5868f046945`](https://github.com/NixOS/nixpkgs/commit/8269c09329ef2ffce89312c6f480b5868f046945) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8269c09329ef2ffce89312c6f480b5868f046945..pull/452538/head))
Merge: [`17ccf10414b76eed3ca5df0c78dca5c26f970d25`](https://github.com/NixOS/nixpkgs/commit/17ccf10414b76eed3ca5df0c78dca5c26f970d25)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/18588182788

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
### `x86_64-darwin` (sandbox = true)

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
=========== 314 passed, 6 xfailed, 1115 warnings, 19 errors in 7.03s ===========</pre>

---
### `aarch64-darwin` (sandbox = true)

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
=========== 314 passed, 6 xfailed, 1115 warnings, 19 errors in 2.34s ===========</pre>
