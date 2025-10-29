From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-copy: init at 1.6.1
Date: Wed, 29 Oct 2025 21:39:50 +0000
Message-ID: <456824.c3464203631@nixpkgs.nixlore.dev>
In-Reply-To: <456824@nixpkgs.nixlore.dev>
References: <456824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456824#issuecomment-3464203631
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456824`
Commit: [`a8ce53c13423123d543f5f6893495ab4fba8b0ef`](https://github.com/NixOS/nixpkgs/commit/a8ce53c13423123d543f5f6893495ab4fba8b0ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8ce53c13423123d543f5f6893495ab4fba8b0ef..pull/456824/head))
Merge: [`d6a0aa3e1bab7e066ab7eed070d7d21e522b1d29`](https://github.com/NixOS/nixpkgs/commit/d6a0aa3e1bab7e066ab7eed070d7d21e522b1d29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18922612250

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clippy-copy

---

Error logs: `x86_64-darwin`

clippy-copy
<pre>            rbp    0x309f9c830
            rsp    0x309f9bc28
            r8     0x309f9c168
            r9     0xffffff80
            r10    0x7ff8137106c4
            r11    0xf20
            r12    0x309f9c7c8
            r13    0x7ff8134940c0
            r14    0x309f9c168
            r15    0x3
            rip    0x20019008070c10
            rflags 0x202
            cs     0x2b
            fs     0x0
            gs     0x0
--- FAIL: TestConfigFile (0.00s)
    main_test.go:282: Failed to write test config: open /homeless-shelter/.clippy.conf: no such file or directory
FAIL
FAIL	github.com/neilberkman/clippy/cmd/clippy	13.928s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clippy-copy

---

Error logs: `aarch64-darwin`

clippy-copy
<pre>            r19     0x6
            r20     0x103
            r21     0x206aa2220
            r22     0x20448c000
            r23     0x3cb9d69707
            r24     0x206af49e0
            r25     0x200616000
            r26     0x11c
            r27     0x820
            r28     0x1026a1440
            r29     0x16dd2b730
            lr      0x198b47848
            sp      0x16dd2b710
            pc      0x198b0e388
            fault   0x198b0e388
--- FAIL: TestConfigFile (0.00s)
    main_test.go:282: Failed to write test config: open /homeless-shelter/.clippy.conf: no such file or directory
FAIL
FAIL	github.com/neilberkman/clippy/cmd/clippy	2.649s
FAIL</pre>
