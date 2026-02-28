From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] incus: 6.21.0 -> 6.22.0
Date: Sat, 28 Feb 2026 03:39:20 +0000
Message-ID: <494992.c3976259704@nixpkgs.nixlore.dev>
In-Reply-To: <494992@nixpkgs.nixlore.dev>
References: <494992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494992#issuecomment-3976259704
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494992 --additional-package incus.tests`
Commit: `2d3f3e431375361db0594a084e10bd47926a0f61`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- incus
- incus.agent_loader
- incus.doc
- incus.tests

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- incus
- incus.agent_loader
- incus.doc
- incus.tests

---

Error logs: `aarch64-linux`

incus
<pre>dumping object inventory... done
build succeeded, 10 warnings.

The HTML pages are in doc/html.
CGO_ENABLED=0 go install -v -tags netgo ./cmd/incus-migrate
github.com/lxc/incus/v6/internal/i18n
github.com/lxc/incus/v6/internal/migration
github.com/lxc/incus/v6/internal/eagain
github.com/lxc/incus/v6/shared/archive
github.com/lxc/incus/v6/internal/rsync
github.com/lxc/incus/v6/cmd/incus/usage
github.com/lxc/incus/v6/shared/cmd
github.com/lxc/incus/v6/cmd/incus-migrate
Incus migration tool built successfully
buildPhase completed in 16 minutes 9 seconds
Running phase: checkPhase
ok      github.com/lxc/incus/v6/cmd/generate-config     0.015s
ok      github.com/lxc/incus/v6/cmd/generate-database/db        207.276s
ok      github.com/lxc/incus/v6/cmd/generate-database/file/boilerplate  0.008s
ok      github.com/lxc/incus/v6/cmd/incus       0.203s</pre>
