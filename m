From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix riscv64-linux build
Date: Sun, 05 Jul 2026 08:46:54 +0000
Message-ID: <536619.c4885433605@nixpkgs.nixlore.dev>
In-Reply-To: <536619@nixpkgs.nixlore.dev>
References: <536619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536619#issuecomment-4885433605
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a QEMU emulation artifact, not a real riscv64 failure.
>
> On native hardware it passes:
>
> ```
> t0213-trace2-ancestry.sh ... ok
> Result: PASS
> ```
>
> The test checks git's trace2 `cmd_ancestry` event, which git builds by walking the process tree and reading each process's `comm` from `/proc/<pid>/stat`. Tests 2-5 truncate the ancestry at the literal string `test-tool` and compare against `test-tool`/`git test-tool`.

Hi,

I think too yes.
Thank for your test.

Best Regards
