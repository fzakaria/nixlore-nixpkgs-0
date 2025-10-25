From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] mu: 1.12.9 -> 1.12.13
Date: Sat, 25 Oct 2025 02:03:46 +0000
Message-ID: <448695.c3445472201@nixpkgs.nixlore.dev>
In-Reply-To: <448695@nixpkgs.nixlore.dev>
References: <448695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448695#issuecomment-3445472201
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448695`
Commit: [`7154737e6badeae651d366c12eb4f90413aba5fa`](https://github.com/NixOS/nixpkgs/commit/7154737e6badeae651d366c12eb4f90413aba5fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7154737e6badeae651d366c12eb4f90413aba5fa..pull/448695/head))
Merge: [`b88d086003e1d166b0c2555fe9a237baeefeb6ef`](https://github.com/NixOS/nixpkgs/commit/b88d086003e1d166b0c2555fe9a237baeefeb6ef)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18796311388

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- lbdb
- mu
- mu.mu4e

---

Error logs: `x86_64-darwin`

mu
<pre>[47/47] 🌗 test-cmd-move                           106s
[47/47] 🌘 test-cmd-move                           107s
[47/47] 🌑 test-cmd-move                           108s
[47/47] 🌒 test-cmd-move                           109s
[47/47] 🌓 test-cmd-move                           110s
[47/47] 🌔 test-cmd-move                           111s
47/47 test-cmd-move                 OK             111.55s

Summary of Failures:

34/47 test-store            FAIL           95.02s   killed by signal 6 SIGABRT

Ok:                 46
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /nix/build/nix-31399-3412072614/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e
