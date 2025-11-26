From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwe: 0.0.33 -> 0.0.56
Date: Wed, 26 Nov 2025 19:48:15 +0000
Message-ID: <461711.c3582983276@nixpkgs.nixlore.dev>
In-Reply-To: <461711@nixpkgs.nixlore.dev>
References: <461711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461711#issuecomment-3582983276
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461711`
Commit: `eae2b013b2e8066f213e74e03ec5195e0f0ca0a2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- iwe

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

iwe
<pre>test extract_section_with_multiple_simple_collisions ... ok
test extract_section_with_source_title_template ... ok
test extract_section_wiki_link ... ok
test extract_one_of_sub_level_section ... FAILED
test extract_section_with_slug_template ... ok

failures:

---- extract_one_of_sub_level_section stdout ----

thread &#x27;extract_one_of_sub_level_section&#x27; (8287) panicked at crates/iwes/tests/fixture.rs:706:21:
unexpected request: Request { id: RequestId(String(&quot;c44d5118-99bc-4a7a-bcbd-9ae99fd33689&quot;)), method: &quot;workspace/inlayHint/refresh&quot;, params: Null }

failures:
    extract_one_of_sub_level_section

test result: FAILED. 26 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.32s

error: test failed, to rerun pass `-p iwes --test extract_test`</pre>
