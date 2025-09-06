From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 21:28:44 +0000
Message-ID: <440426.c3263231886@nixpkgs.nixlore.dev>
In-Reply-To: <440426@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#issuecomment-3263231886
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440426`
Commit: `731f190b1d60a96a247e6d49e89f99670be18320`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- plakar

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- plakar

---

Error logs: `aarch64-linux`

plakar
<pre>Building subPackage ./utils/btreescan
Building subPackage ./versioning
buildPhase completed in 2 minutes 2 seconds
Running phase: checkPhase
ok      github.com/PlakarKorp/plakar/api        0.059s
ok      github.com/PlakarKorp/plakar/appcontext 0.024s
ok      github.com/PlakarKorp/plakar/btree      0.008s
ok      github.com/PlakarKorp/plakar/chunking   0.005s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/agent       0.448s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/archive     0.131s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/backup      0.235s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/cat 0.760s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/check       0.302s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/clone       0.170s
ok      github.com/PlakarKorp/plakar/cmd/plakar/subcommands/config      0.024s
# github.com/PlakarKorp/plakar/cmd/plakar/subcommands/create [github.com/PlakarKorp/plakar/cmd/plakar/subcommands/create.test]
cmd/plakar/subcommands/create/create_test.go:120:16: undefined: syscall.Dup2
cmd/plakar/subcommands/create/create_test.go:122:16: undefined: syscall.Dup2
FAIL    github.com/PlakarKorp/plakar/cmd/plakar/subcommands/create [build failed]
FAIL</pre>
