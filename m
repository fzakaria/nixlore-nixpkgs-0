From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Sat, 02 Aug 2025 08:42:59 +0000
Message-ID: <429517.c3146367926@nixpkgs.nixlore.dev>
In-Reply-To: <429517@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#issuecomment-3146367926
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429517`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16691657667

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- wahay

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- wahay

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wahay

---

Error logs: `x86_64-darwin`

wahay
<pre>
goroutine 25 [running]:
	goroutine running on other thread; stack unavailable
created by gopkg.in/check%2ev1.(*suiteRunner).forkCall in goroutine 7
	gopkg.in/check.v1@v1.0.0-20201130134442-10cb98267c6c/check.go:666 +0x235
FAIL	github.com/digitalautonomy/wahay/hosting	600.056s
=== RUN   Test
OK: 8 passed
--- PASS: Test (0.01s)
PASS
coverage: 100.0% of statements
ok  	github.com/digitalautonomy/wahay/test	0.028s	coverage: 100.0% of statements
=== RUN   Test
OK: 27 passed
--- PASS: Test (3.02s)
PASS
coverage: 56.7% of statements
ok  	github.com/digitalautonomy/wahay/tor	3.038s	coverage: 56.7% of statements
FAIL
make: *** [Makefile:80: test] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wahay
