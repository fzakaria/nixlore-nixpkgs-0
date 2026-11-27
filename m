From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.64.3 -> 0.65.0
Date: Fri, 27 Nov 2026 04:09:55 +0000
Message-ID: <593848.r6083388299@nixpkgs.nixlore.dev>
In-Reply-To: <593848@nixpkgs.nixlore.dev>
References: <593848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593848#pullrequestreview-6083388299
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since the Tier 1 Linux build passes, this PR can be merged, so I'm approving it now.

However, I'm not sure if the Darwin build will pass on Hydra (it fails only with `sandbox=true` on GHA). I'll open a follow-up PR to skip the failing test on Darwin.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593848`
Commit: `c5f0fa6002e439b190b35cd08161625b1ff9d856`

---
### `x86_64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-biome

---
### `aarch64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-biome

---
### `aarch64-darwin` (sandbox=true)

  ❌ 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---

dprint
<pre>test utils::url::test::request_error_message_when_cannot_connect ... ok
test utils::url::test::should_make_single_attempt_when_failing_fast ... ok
test utils::unsync::test::semaphore ... ok
test utils::url::test::unsafe_ignore_cert ... ok
test environment::real_environment::test::should_watch_files_that_may_not_exist ... FAILED

failures:

---- environment::real_environment::test::should_watch_files_that_may_not_exist stdout ----

thread &#x27;environment::real_environment::test::should_watch_files_that_may_not_exist&#x27; (87209) panicked at crates/dprint/src/environment/real_environment.rs:1166:9:
assertion failed: matches!(change, Ok(Some(())))

failures:
    environment::real_environment::test::should_watch_files_that_may_not_exist

test result: FAILED. 1646 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 24.64s

error: test failed, to rerun pass `-p dprint --bin dprint`</pre>

---
### `aarch64-darwin` (sandbox=false)

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45934598300) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
