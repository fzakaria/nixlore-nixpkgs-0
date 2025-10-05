From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 17:59:23 +0000
Message-ID: <448907.c3369220873@nixpkgs.nixlore.dev>
In-Reply-To: <448907@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907#issuecomment-3369220873
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
thread &#x27;test_stdin_processing&#x27; panicked at hygg/tests/integration_test.rs:293:7:
hygg should have exited when stdout is not a TTY
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Hmm, we could investigate to get more information on what is causing the test to fail. Then it might be nice to report it upstream. 
We might set platforms anyway, and not have `x86_64-darwin` if this is too complex and taking too long
