From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.49.0 -> 0.50.0
Date: Wed, 24 Sep 2025 16:18:05 +0000
Message-ID: <445623.c3329742930@nixpkgs.nixlore.dev>
In-Reply-To: <445623@nixpkgs.nixlore.dev>
References: <445623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445623#issuecomment-3329742930
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445623 --additional-package vector.tests`
Commit: `71f7c864d5e0dd88f7b0a83b6b7778b18cf3a48d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vector.tests.vector.syslog-quickwit

  :white_check_mark: 7 packages built:

- vector
- vector.tests.vector.api
- vector.tests.vector.caddy-clickhouse
- vector.tests.vector.dnstap
- vector.tests.vector.file-sink
- vector.tests.vector.journald-clickhouse
- vector.tests.vector.nginx-clickhouse

quickwit failed to compile, which doesn't indicate a vector issue.
