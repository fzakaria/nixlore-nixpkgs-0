From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emissary: init at 0.3.0
Date: Fri, 23 Jan 2026 08:14:20 +0000
Message-ID: <479114.c3788972301@nixpkgs.nixlore.dev>
In-Reply-To: <479114@nixpkgs.nixlore.dev>
References: <479114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479114#issuecomment-3788972301
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some test fail on `darwin`  now.

### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- emissary

---

Error logs: `aarch64-darwin`

emissary
<pre>called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    proxy::http::tests::address_book_enabled_but_host_not_found
    proxy::http::tests::connect_to_i2p_without_address_book
    proxy::http::tests::invalid_request
    proxy::http::tests::outproxy_given_as_i2p_host_but_no_address_book
    proxy::http::tests::outproxy_not_configured
    proxy::http::tests::outproxy_not_found_in_address_book
    proxy::http::tests::outproxy_resolved_from_i2p_hostname
    proxy::socks::tests::invalid_request
    proxy::socks::tests::socksv4_client
    proxy::socks::tests::socksv5_auth_ignored
    proxy::socks::tests::socksv5_ipv4_ignored
    proxy::socks::tests::socksv5_ipv6_ignored

test result: FAILED. 31 passed; 12 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `--bin emissary-cli`</pre>
