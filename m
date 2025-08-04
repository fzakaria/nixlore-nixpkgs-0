From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: fix build on darwin
Date: Mon, 04 Aug 2025 21:49:01 +0000
Message-ID: <431029.c3152497477@nixpkgs.nixlore.dev>
In-Reply-To: <431029@nixpkgs.nixlore.dev>
References: <431029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431029#issuecomment-3152497477
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431029`
Commit: `bd853b70ffc083b67c314df50b3c0fa69aeb1f10`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crush

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crush

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- crush

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- crush

---

Error logs: `x86_64-darwin`

crush
<pre>ok      github.com/charmbracelet/crush/internal/config  0.564s
ok      github.com/charmbracelet/crush/internal/csync   0.539s
ok      github.com/charmbracelet/crush/internal/env     0.418s
ok      github.com/charmbracelet/crush/internal/fsext   0.414s
ok      github.com/charmbracelet/crush/internal/llm/prompt      0.461s
ok      github.com/charmbracelet/crush/internal/llm/provider    0.902s [no tests to run]
ok      github.com/charmbracelet/crush/internal/llm/tools       0.470s
ok      github.com/charmbracelet/crush/internal/log     0.520s
--- FAIL: TestPermissionService_SequentialProperties (0.01s)
    --- FAIL: TestPermissionService_SequentialProperties/Concurrent_requests_with_different_outcomes (0.00s)
        permission_test.go:245:
                Error Trace:    /private/tmp/nix-build-crush-0.2.1.drv-0/source/internal/permission/permission_test.go:245
                Error:          Not equal:
                                expected: 2
                                actual  : 1
                Test:           TestPermissionService_SequentialProperties/Concurrent_requests_with_different_outcomes
                Messages:       Should have 2 granted and 1 denied
FAIL
FAIL    github.com/charmbracelet/crush/internal/permission      0.421s
FAIL</pre>
