From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: unconditionally set _GNU_SOURCE
Date: Fri, 12 Sep 2025 20:15:57 +0000
Message-ID: <441527.c3286707268@nixpkgs.nixlore.dev>
In-Reply-To: <441527@nixpkgs.nixlore.dev>
References: <441527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441527#issuecomment-3286707268
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested building `pkgsCross.aarch64-multiplatform-musl.perl` in the perl-updates branch with 5.42 - and it seems to work even without this change.

```

❯ ldd result/bin/perl
        linux-vdso.so.1 (0x0000ffff5418c000)
        libc.so => /nix/store/klq396x0gbsqk6dzs2zsbyylf79gkd3d-musl-aarch64-unknown-linux-musl-1.2.5/lib/libc.so (0x0000ffff53c90000)
```
