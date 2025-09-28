From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: 1.7.4 -> 1.8.0
Date: Sun, 28 Sep 2025 19:21:41 +0000
Message-ID: <446429.c3344161315@nixpkgs.nixlore.dev>
In-Reply-To: <446429@nixpkgs.nixlore.dev>
References: <446429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446429#issuecomment-3344161315
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446429`
Commit: [`e08e04871f7572082f72d6679e73e9ca26a8e308`](https://github.com/NixOS/nixpkgs/commit/e08e04871f7572082f72d6679e73e9ca26a8e308) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e08e04871f7572082f72d6679e73e9ca26a8e308..pull/446429/head))
Merge: [`6985b422c7ebd1127692778bed1cbd8308eee2a0`](https://github.com/NixOS/nixpkgs/commit/6985b422c7ebd1127692778bed1cbd8308eee2a0)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18078624360

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shiori

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shiori

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shiori

---

Error logs: `x86_64-darwin`

shiori
<pre>Building subPackage ./webapp
buildPhase completed in 3 minutes 24 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go:700 +0x713
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go:700 +0x713
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go:700 +0x713
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/vjqwxk08lxjarl7q6vhvvka60y7fv95c-shiori-1.8.0/share/bash-completion/completions/shiori.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shiori

---

Error logs: `aarch64-darwin`

shiori
<pre>Building subPackage ./webapp
buildPhase completed in 40 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: panic: open /etc/protocols: operation not permittedopen /etc/protocols: operation not permitted

goroutine goroutine 11 [ [runningrunning]:
]:
modernc.org/libc/honnef.co/go/netdb.init.0modernc.org/libc/honnef.co/go/netdb.init.0(()
)
		modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.gomodernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go::700700 + +0x5b8
0x5b8
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go:700 +0x5b8
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/1gf6wxc4yi0mgcjzqqj63ymwjdbpgqcw-shiori-1.8.0/share/bash-completion/completions/shiori.bash&#x27; does not exist or has zero size</pre>
