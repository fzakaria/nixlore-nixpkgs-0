From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 20:36:26 +0000
Message-ID: <560993.c5575418126@nixpkgs.nixlore.dev>
In-Reply-To: <560993@nixpkgs.nixlore.dev>
References: <560993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560993#issuecomment-5575418126
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560993`
Commit: `11830f1a0ea7b05323e9198a4ace9d79e19007fc`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tgrep

---

tgrep
<pre>tgrep serve did not start within 30 seconds

---- concurrent_different_searches stdout ----

thread &#x27;concurrent_different_searches&#x27; (233352673) panicked at tgrep-cli/tests/concurrent_search.rs:89:13:
tgrep serve did not start within 30 seconds

failures:
    concurrent_different_searches
    concurrent_high_volume_searches
    concurrent_identical_searches
    concurrent_search_and_status_requests
    concurrent_searches_on_single_connection
    concurrent_searches_with_different_options
    server_supports_negative_lookahead_fallback

test result: FAILED. 0 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 30.16s

error: test failed, to rerun pass `-p tgrep-cli --test concurrent_search`</pre>
