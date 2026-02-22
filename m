From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: switch to buildNpmPackage
Date: Sun, 22 Feb 2026 19:56:28 +0000
Message-ID: <493097.c3941612594@nixpkgs.nixlore.dev>
In-Reply-To: <493097@nixpkgs.nixlore.dev>
References: <493097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493097#issuecomment-3941612594
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about __structuredAttrs = true?

I didn't fully understand you earlier, and now I tried it and got:

```
Validating consistency between /build/source/package-lock.json and /nix/store/kgi3358kv8yp6ixv7g1n9js2kqdd57vn-Sharedown-5.3.6-unstable-2025-12-16-npm-deps/package-lock.json

thread 'main' (24) panicked at src/main.rs:153:58:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
