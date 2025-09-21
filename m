From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeon: 1.1.0 -> 1.3.0
Date: Sun, 21 Sep 2025 05:12:45 +0000
Message-ID: <444856.c3315508112@nixpkgs.nixlore.dev>
In-Reply-To: <444856@nixpkgs.nixlore.dev>
References: <444856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444856#issuecomment-3315508112
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444856`
Commit: [`91329622e46caea897e0415dcd0899075013a95b`](https://github.com/NixOS/nixpkgs/commit/91329622e46caea897e0415dcd0899075013a95b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91329622e46caea897e0415dcd0899075013a95b..pull/444856/head))
Merge: [`d3159219c5390a855f843e8c0bcf4a33f705891e`](https://github.com/NixOS/nixpkgs/commit/d3159219c5390a855f843e8c0bcf4a33f705891e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17888958047

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- opencloud
- pigeon
- verifpal

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- opencloud
- pigeon
- verifpal

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opencloud

  :white_check_mark: 2 packages built:

- pigeon
- verifpal

---

Error logs: `x86_64-darwin`

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.026 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.03s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	2.665s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opencloud

  :white_check_mark: 2 packages built:

- pigeon
- verifpal

---

Error logs: `aarch64-darwin`

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.006 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.027s
FAIL</pre>
