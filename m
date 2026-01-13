From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 12.5.0 -> 12.5.2
Date: Tue, 13 Jan 2026 16:28:58 +0000
Message-ID: <479610.c3745269699@nixpkgs.nixlore.dev>
In-Reply-To: <479610@nixpkgs.nixlore.dev>
References: <479610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479610#issuecomment-3745269699
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not sure ofborg is adding value...

I realized we're only running runner tests against latest. Should we also run them for LTS?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479610 --additional-package forgejo-runner.tests`
Commit: `41a2edb0c24bf2465ae01a4141cd0ca9fc1bc0b6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- forgejo-runner
- forgejo-runner.tests.sqlite3

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- forgejo-runner
- forgejo-runner.tests.sqlite3
