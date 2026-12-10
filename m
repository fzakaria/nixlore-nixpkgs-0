From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.truffleruby: 34.0.1 -> 40.1.1
Date: Thu, 10 Dec 2026 08:11:53 +0000
Message-ID: <565089.c7579609285@nixpkgs.nixlore.dev>
In-Reply-To: <565089@nixpkgs.nixlore.dev>
References: <565089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565089#issuecomment-7579609285
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210081153.YmLlfhyJyVdicBrUzz71cZqyHbs8cwqIwXv8gxvhm74@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565089 --checkout commit`
Commit: `15af8d5af117a9a83a893ae052aa7cf517a714f8`

---
### `aarch64-darwin`

  ✅ 1 package built:

- graalvmPackages.truffleruby

### Reviewed Points

- [x] package version fits guidelines (34.0.1 -> 40.1.1, from the upstream `graal-40.1.1` release)
- [x] package builds on aarch64-darwin and x86_64-linux
- [x] executables tested on aarch64-darwin: `ruby --version` reports TruffleRuby 40.1.1, `require "openssl"`, `"psych"` and
`"zlib"` load (OpenSSL 3.5.9, libyaml 0.2.5), `irb` evaluates `1 + 1`
- [x] executables tested on x86_64-linux: same checks
- [x] no change of upstream; assets still come from truffleruby/truffleruby releases
- [x] all depending packages build (only `graalvmPackages.truffleruby` is rebuilt)

### Comments

The hashes match an independent run of `update.sh truffleruby` for 40.1.1.
