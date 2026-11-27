From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.26.0 -> 0.27.1
Date: Fri, 27 Nov 2026 18:32:40 +0000
Message-ID: <591570.c7225598214@nixpkgs.nixlore.dev>
In-Reply-To: <591570@nixpkgs.nixlore.dev>
References: <591570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591570#issuecomment-7225598214
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591570`
Commit: `bcedef5083f7a7bfeaf621af6207e5ad6589cecd`

---
### `x86_64-linux`

  ✅ 1 package built:

- clipcat

---
### `aarch64-linux`

  ✅ 1 package built:

- clipcat

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- clipcat

---

clipcat
<pre>assertion `left == right` failed
  left: Rofi
 right: Choose
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- config::tests::test_finder_defaults stdout ----

thread &#x27;config::tests::test_finder_defaults&#x27; (23641377) panicked at clipcat-menu/src/config.rs:427:9:
assertion `left == right` failed
  left: 15
 right: 30

failures:
    config::tests::test_comprehensive_toml_defaults_match_config_default
    config::tests::test_finder_defaults

test result: FAILED. 14 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p clipcat-menu --bin clipcat-menu`</pre>
