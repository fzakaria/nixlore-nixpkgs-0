From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 21 Feb 2026 18:06:05 +0000
Message-ID: <491124.c3939182499@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3939182499
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491124`
Commit: [`d4480a5689704cfe8f6182428cdd9f84fa1825f5`](https://github.com/NixOS/nixpkgs/commit/d4480a5689704cfe8f6182428cdd9f84fa1825f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4480a5689704cfe8f6182428cdd9f84fa1825f5..pull/491124/head))
Merge: [`22fc83aae9f7808e5ca1882aa556c3a2bea3b331`](https://github.com/NixOS/nixpkgs/commit/22fc83aae9f7808e5ca1882aa556c3a2bea3b331)

Logs: https://github.com/DuskyElf/nixpkgs-review-gha/actions/runs/22261314297

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- voxtype
- voxtype-onnx
- voxtype-vulkan

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- voxtype
- voxtype-onnx

  :white_check_mark: 1 package built:

- voxtype-vulkan

---

Error logs: `aarch64-linux`

voxtype
<pre>test text::tests::test_spoken_punctuation_case_insensitive ... ok
test text::tests::test_spoken_punctuation_multi_word ... ok

failures:

---- output::post_process::tests::test_whitespace_trimming stdout ----

thread &#x27;output::post_process::tests::test_whitespace_trimming&#x27; (4719) panicked at src/output/post_process.rs:238:9:
assertion `left == right` failed
  left: &quot;ignored&quot;
 right: &quot;hello&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    output::post_process::tests::test_whitespace_trimming

test result: FAILED. 482 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.75s

error: test failed, to rerun pass `--lib`</pre>

voxtype-onnx
<pre>test vad::tests::test_whisper_vad_model_url ... ok
test vad::whisper_vad::tests::test_threshold_clamping ... ok

failures:

---- output::post_process::tests::test_whitespace_trimming stdout ----

thread &#x27;output::post_process::tests::test_whitespace_trimming&#x27; (6549) panicked at src/output/post_process.rs:238:9:
assertion `left == right` failed
  left: &quot;ignored&quot;
 right: &quot;hello&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    output::post_process::tests::test_whitespace_trimming

test result: FAILED. 528 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.74s

error: test failed, to rerun pass `--lib`</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
