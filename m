From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud: 5.0.1 -> 5.0.2
Date: Thu, 05 Feb 2026 20:17:12 +0000
Message-ID: <487391.c3855978682@nixpkgs.nixlore.dev>
In-Reply-To: <487391@nixpkgs.nixlore.dev>
References: <487391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487391#issuecomment-3855978682
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487391`
Commit: [`46ce70b27cd7427add229600ca416669071534e6`](https://github.com/NixOS/nixpkgs/commit/46ce70b27cd7427add229600ca416669071534e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46ce70b27cd7427add229600ca416669071534e6..pull/487391/head))
Merge: [`5a7935c238e606d565a36e5f036f109ca06eaa14`](https://github.com/NixOS/nixpkgs/commit/5a7935c238e606d565a36e5f036f109ca06eaa14)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/21725325278

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opencloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opencloud

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencloud

---

Error logs: `x86_64-darwin`

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.040 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.05s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	3.089s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencloud

---

Error logs: `aarch64-darwin`

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.008 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.033s
FAIL</pre>
