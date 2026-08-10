From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemmy: add NGI maintainers and follow packaging guidelines
Date: Mon, 10 Aug 2026 13:49:24 +0000
Message-ID: <551137.c5241178639@nixpkgs.nixlore.dev>
In-Reply-To: <551137@nixpkgs.nixlore.dev>
References: <551137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551137#issuecomment-5241178639
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551137 --package nixosTests.lemmy`
Commit: `4527cad2dcc5625c9f9c9c67f2f574fce7402938`

Workflow: https://github.com/lucasew/nixcfg/actions/runs/31392341940

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.lemmy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.lemmy

`lemmy-ui` built on aarch64. `nixosTests.lemmy-aarch64-linux.log` in the artifact is empty; the VM test drv log was not uploaded. Likely runner OOM/timeout on the QEMU test, not a package compile failure.

Edit: issue is that the arm runners there do not support KVM
