From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: 10.4.4 -> 10.5.0
Date: Tue, 14 Oct 2025 00:10:22 +0000
Message-ID: <451733.c3399463485@nixpkgs.nixlore.dev>
In-Reply-To: <451733@nixpkgs.nixlore.dev>
References: <451733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451733#issuecomment-3399463485
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451733`
Commit: [`78260c9528fe8e1384036dec1777a3cf02e1b357`](https://github.com/NixOS/nixpkgs/commit/78260c9528fe8e1384036dec1777a3cf02e1b357) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78260c9528fe8e1384036dec1777a3cf02e1b357..pull/451733/head))
Merge: [`2fa7084f54ac075de8b92cba5bc307147583c5bc`](https://github.com/NixOS/nixpkgs/commit/2fa7084f54ac075de8b92cba5bc307147583c5bc)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480827303

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wstunnel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wstunnel

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wstunnel

---

Error logs: `x86_64-darwin`

wstunnel
<pre>    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_1
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_2
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_3
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_4
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_5
    protocols::http_proxy::server::tests::test_handle_new_connection::case_1
    protocols::http_proxy::server::tests::test_handle_new_connection::case_2
    protocols::http_proxy::server::tests::test_handle_new_connection::case_3
    protocols::http_proxy::server::tests::test_handle_new_connection::case_4
    protocols::http_proxy::server::tests::test_handle_new_connection::case_5
    protocols::http_proxy::server::tests::test_handle_new_connection::case_6
    protocols::udp::server::tests::test_multiple_client
    protocols::udp::server::tests::test_udp_server
    protocols::udp::server::tests::test_udp_should_timeout
    test_integrations::test_tcp_tunnel
    test_integrations::test_udp_tunnel

test result: FAILED. 28 passed; 16 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.87s

error: test failed, to rerun pass `-p wstunnel --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wstunnel

---

Error logs: `aarch64-darwin`

wstunnel
<pre>    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_1
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_2
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_3
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_4
    protocols::http_proxy::server::tests::test_handle_new_connect_connection::case_5
    protocols::http_proxy::server::tests::test_handle_new_connection::case_1
    protocols::http_proxy::server::tests::test_handle_new_connection::case_2
    protocols::http_proxy::server::tests::test_handle_new_connection::case_3
    protocols::http_proxy::server::tests::test_handle_new_connection::case_4
    protocols::http_proxy::server::tests::test_handle_new_connection::case_5
    protocols::http_proxy::server::tests::test_handle_new_connection::case_6
    protocols::udp::server::tests::test_multiple_client
    protocols::udp::server::tests::test_udp_server
    protocols::udp::server::tests::test_udp_should_timeout
    test_integrations::test_tcp_tunnel
    test_integrations::test_udp_tunnel

test result: FAILED. 28 passed; 16 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.83s

error: test failed, to rerun pass `-p wstunnel --lib`</pre>
