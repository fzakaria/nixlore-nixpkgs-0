From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: 0.34.0 -> 0.38.0
Date: Sun, 05 Oct 2025 00:09:10 +0000
Message-ID: <443795.c3368619033@nixpkgs.nixlore.dev>
In-Reply-To: <443795@nixpkgs.nixlore.dev>
References: <443795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443795#issuecomment-3368619033
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443795`
Commit: [`20607dff73b47198bb0c61358067eeb36839a88b`](https://github.com/NixOS/nixpkgs/commit/20607dff73b47198bb0c61358067eeb36839a88b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20607dff73b47198bb0c61358067eeb36839a88b..pull/443795/head))
Merge: [`d78a03ec1db636affecc235aa7d9db5a1efe2386`](https://github.com/NixOS/nixpkgs/commit/d78a03ec1db636affecc235aa7d9db5a1efe2386)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18250726935

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlpage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqlpage

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sqlpage

---

Error logs: `x86_64-darwin`

sqlpage
<pre>called `Result::unwrap()` on an `Err` value: Error(&quot;Failed to parse socket address \&quot;localhost:1234\&quot;: failed to lookup address information: nodename nor servname provided, or not known&quot;, line: 1, column: 31)

---- webserver::http_request_info::test::test_extract_urlencoded_request stdout ----
[2025-10-05T00:08:44Z TRACE mio::poll] registering event source with poller: token=Token(1), interests=READABLE

thread &#x27;webserver::http_request_info::test::test_extract_urlencoded_request&#x27; panicked at src/webserver/http_request_info.rs:298:85:
called `Result::unwrap()` on an `Err` value: Error(&quot;Failed to parse socket address \&quot;localhost:1234\&quot;: failed to lookup address information: nodename nor servname provided, or not known&quot;, line: 1, column: 31)

failures:
    filesystem::test_sql_file_read_utf8
    render::tests::test_delayed
    render::tests::test_split_template_render
    webserver::http_request_info::test::test_extract_empty_request
    webserver::http_request_info::test::test_extract_multipart_form_data
    webserver::http_request_info::test::test_extract_urlencoded_request

test result: FAILED. 97 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sqlpage

---

Error logs: `aarch64-darwin`

sqlpage
<pre>called `Result::unwrap()` on an `Err` value: Error(&quot;Failed to parse socket address \&quot;localhost:1234\&quot;: failed to lookup address information: nodename nor servname provided, or not known&quot;, line: 1, column: 31)

---- webserver::http_request_info::test::test_extract_urlencoded_request stdout ----
[2025-10-04T23:51:56Z TRACE mio::poll] registering event source with poller: token=Token(1), interests=READABLE

thread &#x27;webserver::http_request_info::test::test_extract_urlencoded_request&#x27; panicked at src/webserver/http_request_info.rs:298:85:
called `Result::unwrap()` on an `Err` value: Error(&quot;Failed to parse socket address \&quot;localhost:1234\&quot;: failed to lookup address information: nodename nor servname provided, or not known&quot;, line: 1, column: 31)

failures:
    filesystem::test_sql_file_read_utf8
    render::tests::test_delayed
    render::tests::test_split_template_render
    webserver::http_request_info::test::test_extract_empty_request
    webserver::http_request_info::test::test_extract_multipart_form_data
    webserver::http_request_info::test::test_extract_urlencoded_request

test result: FAILED. 97 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`</pre>
