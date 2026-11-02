From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] gitlab-runner: 19.0.0 -> 19.5.3
Date: Mon, 02 Nov 2026 09:58:38 +0000
Message-ID: <582160.c6574249524@nixpkgs.nixlore.dev>
In-Reply-To: <582160@nixpkgs.nixlore.dev>
References: <582160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582160#issuecomment-6574249524
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582160`
Commit: `ed6752f5da414a9f4d29d1a40c8bc04c9f3e5495`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gitlab-runner

---

gitlab-runner
<pre>untracked_test_file.txt: found 1 matching artifact files and directories
WARNING: processPath: artifact path is not a subpath of project directory: /absolute.txt
/build/source/commands/helpers/file.txt: found 1 matching artifact files and directories
WARNING: processPath: artifact path is not a subpath of project directory: /**/absolute.txt
WARNING: processPath: artifact path is not a subpath of project directory: ../../../relative.txt
WARNING: not_existing_file.txt: no matching files. Ensure that the artifact path is relative to the working directory (/build/source/commands/helpers)
untracked_test_file.txt: found 1 matching artifact files and directories
untracked_test_file.txt: found 1 matching artifact files and directories
untracked_test_file.txt: found 1 matching artifact files and directories
untracked_test_file.txt: found 1 matching artifact files and directories
--- FAIL: TestProxyExecBackgroundProcess (5.00s)
    proxy_exec_test.go:100: proxy-exec did not return within 5s — likely blocked on inherited stdout/stderr FDs
ERROR: exec: WaitDelay expired before I/O complete
WARNING: Retrying...                                error=error
WARNING: Retrying...                                error=error
WARNING: Retrying...                                error=error
helper version 19.5.2 (revision v19.5.2) matches the runner
FAIL
FAIL	gitlab.com/gitlab-org/gitlab-runner/commands/helpers	14.528s
FAIL</pre>
