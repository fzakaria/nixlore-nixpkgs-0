From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 2.8.0 -> 2.11.0
Date: Thu, 08 Jan 2026 08:56:48 +0000
Message-ID: <477999.c3722869965@nixpkgs.nixlore.dev>
In-Reply-To: <477999@nixpkgs.nixlore.dev>
References: <477999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477999#issuecomment-3722869965
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477999`
Commit: [`5dc54169446fd251bdf9b576f5224220e782b768`](https://github.com/NixOS/nixpkgs/commit/5dc54169446fd251bdf9b576f5224220e782b768) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dc54169446fd251bdf9b576f5224220e782b768..pull/477999/head))
Merge: [`9d702cb4b70998990126906032814e11730dab23`](https://github.com/NixOS/nixpkgs/commit/9d702cb4b70998990126906032814e11730dab23)

Logs: https://github.com/konradmalik/nixpkgs-review-gha/actions/runs/20810547238

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mise
- usage

---

Error logs: `x86_64-linux`

usage
<pre>```
```
command=`&quot;/build/source/target/x86_64-unknown-linux-gnu/release/usage&quot; &quot;exec&quot; &quot;node&quot; &quot;../examples/test-usage-double-slash.js&quot; &quot;--debug&quot; &quot;mycmd&quot;`
code=1
stdout=&quot;&quot;
stderr=```
Error:   × No such file or directory (os error 2)

```
failures:
    test_usage_double_slash_execution
    test_usage_double_slash_execution_old

test result: FAILED. 8 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p usage-cli --test examples`</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mise
- usage

---

Error logs: `aarch64-linux`

usage
<pre>```
```
command=`&quot;/build/source/target/aarch64-unknown-linux-gnu/release/usage&quot; &quot;exec&quot; &quot;node&quot; &quot;../examples/test-usage-double-slash.js&quot; &quot;--debug&quot; &quot;mycmd&quot;`
code=1
stdout=&quot;&quot;
stderr=```
Error:   × No such file or directory (os error 2)

```
failures:
    test_usage_double_slash_execution
    test_usage_double_slash_execution_old

test result: FAILED. 8 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p usage-cli --test examples`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mise
- usage

---

Error logs: `x86_64-darwin`

usage
<pre>```
```
command=`&quot;/nix/build/nix-13838-355043372/source/target/x86_64-apple-darwin/release/usage&quot; &quot;exec&quot; &quot;node&quot; &quot;../examples/test-usage-double-slash-old.js&quot; &quot;--debug&quot; &quot;mycmd&quot;`
code=1
stdout=&quot;&quot;
stderr=```
Error:   × No such file or directory (os error 2)

```
failures:
    test_usage_double_slash_execution
    test_usage_double_slash_execution_old

test result: FAILED. 8 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.35s

error: test failed, to rerun pass `-p usage-cli --test examples`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mise
- usage

---

Error logs: `aarch64-darwin`

usage
<pre>```
```
command=`&quot;/nix/build/nix-17232-2242356596/source/target/aarch64-apple-darwin/release/usage&quot; &quot;exec&quot; &quot;node&quot; &quot;../examples/test-usage-double-slash-old.js&quot; &quot;--debug&quot; &quot;mycmd&quot;`
code=1
stdout=&quot;&quot;
stderr=```
Error:   × No such file or directory (os error 2)

```
failures:
    test_usage_double_slash_execution
    test_usage_double_slash_execution_old

test result: FAILED. 8 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p usage-cli --test examples`</pre>
