From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numa: init at 0.20.0
Date: Fri, 29 May 2026 23:40:40 +0000
Message-ID: <521375.c4580681912@nixpkgs.nixlore.dev>
In-Reply-To: <521375@nixpkgs.nixlore.dev>
References: <521375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521375#issuecomment-4580681912
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521375`
Commit: [`c03e9955a164c26c5999f3a7a17d08393b5dab31`](https://github.com/NixOS/nixpkgs/commit/c03e9955a164c26c5999f3a7a17d08393b5dab31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c03e9955a164c26c5999f3a7a17d08393b5dab31..pull/521375/head))
Merge: [`e5b4e17aeb819f696c57b1ff2a4401b61fab0717`](https://github.com/NixOS/nixpkgs/commit/e5b4e17aeb819f696c57b1ff2a4401b61fab0717)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/26667161892

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- numa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- numa

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- numa

---

numa
<pre>    relay::tests::health_endpoint_reports_counters
    relay::tests::rejects_missing_content_type
    relay::tests::rejects_oversized_body
    relay::tests::rejects_targethost_without_dot
    relay::tests::rejects_targetpath_without_leading_slash
    relay::tests::rejects_userinfo_ssrf_attempt
    tcp::tests::pp2_tcp_happy_path_ipv4
    tcp::tests::tcp_concurrent_connections
    tcp::tests::tcp_multiple_queries_on_persistent_connection
    tcp::tests::tcp_oversize_message_closes_connection
    tcp::tests::tcp_resolves_local_zone
    tcp::tests::tcp_servfail_for_unreachable_upstream
    tcp::tests::tcp_servfail_mirrors_client_opt
    udp_listener::tests::specific_bind_v4_round_trip
    udp_listener::tests::wildcard_bind_v4_pins_reply_source
    udp_listener::tests::wildcard_bind_v6_pins_reply_source

test result: FAILED. 439 passed; 60 failed; 0 ignored; 0 measured; 0 filtered out; finished in 9.47s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- numa

---

numa
<pre>    relay::tests::health_endpoint_reports_counters
    relay::tests::rejects_missing_content_type
    relay::tests::rejects_oversized_body
    relay::tests::rejects_targethost_without_dot
    relay::tests::rejects_targetpath_without_leading_slash
    relay::tests::rejects_userinfo_ssrf_attempt
    tcp::tests::pp2_tcp_happy_path_ipv4
    tcp::tests::tcp_concurrent_connections
    tcp::tests::tcp_multiple_queries_on_persistent_connection
    tcp::tests::tcp_oversize_message_closes_connection
    tcp::tests::tcp_resolves_local_zone
    tcp::tests::tcp_servfail_for_unreachable_upstream
    tcp::tests::tcp_servfail_mirrors_client_opt
    udp_listener::tests::specific_bind_v4_round_trip
    udp_listener::tests::wildcard_bind_v4_pins_reply_source
    udp_listener::tests::wildcard_bind_v6_pins_reply_source

test result: FAILED. 439 passed; 60 failed; 0 ignored; 0 measured; 0 filtered out; finished in 9.34s

error: test failed, to rerun pass `--lib`</pre>
