From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Thu, 18 Sep 2025 12:43:24 +0000
Message-ID: <443695.c3307252132@nixpkgs.nixlore.dev>
In-Reply-To: <443695@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#issuecomment-3307252132
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested functionality on `x86_64-linux` and everything is working, but `Darwin` fails in sandbox. Needs investigating what would be the best approach to fix this.

```
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:

modernc.org/libc/honnef.co/go/netdb.init.0()

/nix/build/nix-build-backrest-1.9.2.drv-6928-1740158750/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713

FAIL	github.com/garethgeorge/backrest/internal/api	1.351s
```
