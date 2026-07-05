From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-headless-client: 1.5.5 -> 1.5.10
Date: Sun, 05 Jul 2026 11:29:01 +0000
Message-ID: <538647.c4885855642@nixpkgs.nixlore.dev>
In-Reply-To: <538647@nixpkgs.nixlore.dev>
References: <538647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538647#issuecomment-4885855642
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538647`
Commit: `fc8e7e54d63b72c9a672cf766371fdad8f7fae0f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- firezone-headless-client

---

firezone-headless-client
<pre>
thread &#x27;tests::write_token_creates_parent_directories&#x27; (5967) panicked at headless-client/src/main.rs:897:14:
write_token should create parent directories: EINVAL: Invalid argument

---- tests::write_token_creates_file_with_content stdout ----

thread &#x27;tests::write_token_creates_file_with_content&#x27; (5966) panicked at headless-client/src/main.rs:874:63:
write_token should succeed: EINVAL: Invalid argument

failures:
    tests::set_token_permissions_satisfies_check
    tests::token_roundtrip_write_and_read
    tests::write_token_creates_file_with_content
    tests::write_token_creates_parent_directories
    tests::write_token_overwrites_existing

test result: FAILED. 13 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin firezone-headless-client`</pre>
