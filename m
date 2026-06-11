From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sif: 0-unstable-2026-06-09 -> 0-unstable-2026-06-11
Date: Thu, 11 Jun 2026 23:07:35 +0000
Message-ID: <530572.c4685848146@nixpkgs.nixlore.dev>
In-Reply-To: <530572@nixpkgs.nixlore.dev>
References: <530572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530572#issuecomment-4685848146
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See comment: [#530117 (review)](https://github.com/NixOS/nixpkgs/pull/530117#pullrequestreview-4463373520)

ah, gotcha..

done in 6f8e3f4, version stamped via ldflags (upstream reads lowercase `main.version`, see `cmd/sif/main.go`) and `man/sif.1` installed via installShellFiles

the man page lands in `share/man/man1/`
