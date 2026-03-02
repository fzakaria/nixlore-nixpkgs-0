From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-test-rs: enable checks using dwayne/elm2nix
Date: Mon, 02 Mar 2026 19:57:44 +0000
Message-ID: <495925.c3986590126@nixpkgs.nixlore.dev>
In-Reply-To: <495925@nixpkgs.nixlore.dev>
References: <495925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495925#issuecomment-3986590126
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495925`
Commit: [`a7f9faba8ecad8856f5737b62e50566bbfe4431b`](https://github.com/NixOS/nixpkgs/commit/a7f9faba8ecad8856f5737b62e50566bbfe4431b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7f9faba8ecad8856f5737b62e50566bbfe4431b..pull/495925/head))
Merge: [`6f030c457fbdc00a9d6ff82d985f734d50b1b5bc`](https://github.com/NixOS/nixpkgs/commit/6f030c457fbdc00a9d6ff82d985f734d50b1b5bc)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22592771792

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-test-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-test-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elmPackages.elm-test-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- elmPackages.elm-test-rs

---

Error logs: `aarch64-darwin`

elmPackages.elm-test-rs
<pre>
From there open a NEW issue at https://github.com/elm/compiler/issues with your
reduced example pasted in directly. (Not a link to a repo or gist!) Do not worry
about if someone else saw something similar. More examples is better!

This kind of error is usually tied up in larger architectural choices that are
hard to change, so even when we have a couple good examples, it can take some
time to resolve in a solid way.elm: /nix/build/nix-16503-1922714003/source/tests/example-projects/failing/distribution-expect-failing-distribution/elm-stuff/tests-0.19.1/elm-stuff/0.19.1/d.dat: withBinaryFile: resource busy (file is locked)
```


note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    check_all_failing

test result: FAILED(B. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.78s

error: test failed, to rerun pass `--test end-to-end`</pre>
</details>
</details>
