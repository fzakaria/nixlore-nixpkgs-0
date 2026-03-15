From: "schlich" <schlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xs: init at 0.11.0
Date: Sun, 15 Mar 2026 19:16:25 +0000
Message-ID: <491073.c4063709274@nixpkgs.nixlore.dev>
In-Reply-To: <491073@nixpkgs.nixlore.dev>
References: <491073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491073#issuecomment-4063709274
X-GitHub-Login: schlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491073`
Commit: [`36d91e6655f54a0f4a2513d2bd7151d3059cfe98`](https://github.com/NixOS/nixpkgs/commit/36d91e6655f54a0f4a2513d2bd7151d3059cfe98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36d91e6655f54a0f4a2513d2bd7151d3059cfe98..pull/491073/head))
Merge: [`291d600493749b24c0b8b5a932c14782fa00ebb7`](https://github.com/NixOS/nixpkgs/commit/291d600493749b24c0b8b5a932c14782fa00ebb7)

Logs: https://github.com/schlich/nixpkgs-review-gha/actions/runs/23115954484

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xs

---

Error logs: `x86_64-darwin`

xs
<pre>test test_integration ... {&quot;topic&quot;:&quot;note&quot;,&quot;id&quot;:&quot;03frkjonb8mthat5okorpkn0e&quot;,&quot;hash&quot;:&quot;sha256-TvgDcdg0JnFOEUYAdePEXelAWRjyVC+2MPS6V88eQXk=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}ok
test test_last_wildcard_topic ... {&quot;topic&quot;:&quot;W.foo&quot;,&quot;id&quot;:&quot;03frkjoqqxpj4bqj9uxb8hdlp&quot;,&quot;hash&quot;:&quot;sha256-p5N7ZLjKpY8Dchu2us9ceMsjX+vg5wsbhM2ZVBRhoI4=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;W.bar&quot;,&quot;id&quot;:&quot;03frkjor7hrmhy2zwkcqk9am1&quot;,&quot;hash&quot;:&quot;sha256-FjZ6rLZ6SgF8jairlWgsyzkIY3gPcRTdoKDgxVZEx8Q=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}ok
test test_sqlite_commands_available ... nullok
test test_xs_last_cli ... {&quot;topic&quot;:&quot;alpha&quot;,&quot;id&quot;:&quot;03frkjoxk2ozn20hlgfdwa8s8&quot;,&quot;hash&quot;:&quot;sha256-9V/xb2b0M2Ama5Xbb4/sAddgMQVDBq5KSzgFmPbP0RQ=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;alpha&quot;,&quot;id&quot;:&quot;03frkjoy1zyupl6252wajsryd&quot;,&quot;hash&quot;:&quot;sha256-LDpCSddwcAWGSdvYItyveVdYb85CjPssqIuUdB7aiwc=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;alpha&quot;,&quot;id&quot;:&quot;03frkjoyj0fjbibfxjqmpz9i5&quot;,&quot;hash&quot;:&quot;sha256-9G3SilSZ2O/vC4+47h7BxaXkB8k4F0HVdrqN609Z7D8=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;beta&quot;,&quot;id&quot;:&quot;03frkjoyxwc4uorbglef352re&quot;,&quot;hash&quot;:&quot;sha256-fclvd2yEI+V6J4VImj+cQ/tudWh21q2anKxKpOcuwZM=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;beta&quot;,&quot;id&quot;:&quot;03frkjozflbjfyka6y2bagxkp&quot;,&quot;hash&quot;:&quot;sha256-SBTZIJOsig9KIWOrh97lCbowalj1iIvg7csvzQcSAos=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}{&quot;topic&quot;:&quot;single&quot;,&quot;id&quot;:&quot;03frkjp0qoj59suox38erdjq2&quot;,&quot;hash&quot;:&quot;sha256-Z/H9zSzdH12/f3ZXsmvoT1SVH9PHfxIdTA1aViju08Y=&quot;,&quot;meta&quot;:null,&quot;ttl&quot;:&quot;forever&quot;}ok

failures:

---- test_cat_sse_format stdout ----

thread &#x27;test_cat_sse_format&#x27; (195229) panicked at tests/integration.rs:121:13:
Timeout waiting for sock file
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_cat_sse_format

test result: FAILED. 10 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 15.48s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xs
