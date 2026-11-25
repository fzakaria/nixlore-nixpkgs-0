From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wla-dx: 10.7 -> 10.8
Date: Wed, 25 Nov 2026 13:58:59 +0000
Message-ID: <593050.r6058963378@nixpkgs.nixlore.dev>
In-Reply-To: <593050@nixpkgs.nixlore.dev>
References: <593050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593050#pullrequestreview-6058963378
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Run on aarch64-darwin:

```
$ for a in result/bin/wla-*; do $a | grep -F 10.8 >/dev/null && echo "ok $a" || echo "FAIL $a"; done
ok result/bin/wla-6502
ok result/bin/wla-65816
ok result/bin/wla-65c02
ok result/bin/wla-65ce02
ok result/bin/wla-6800
ok result/bin/wla-68000
ok result/bin/wla-6801
ok result/bin/wla-6809
ok result/bin/wla-8008
ok result/bin/wla-8080
ok result/bin/wla-cp1610
ok result/bin/wla-cx4
ok result/bin/wla-ez80
ok result/bin/wla-gb
ok result/bin/wla-huc6280
ok result/bin/wla-sh2
ok result/bin/wla-spc700
ok result/bin/wla-superfx
ok result/bin/wla-z80
ok result/bin/wla-z80n
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
