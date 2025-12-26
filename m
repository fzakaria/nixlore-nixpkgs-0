From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 12.2.0 -> 12.3.1
Date: Fri, 26 Dec 2025 20:22:10 +0000
Message-ID: <474231.c3693327338@nixpkgs.nixlore.dev>
In-Reply-To: <474231@nixpkgs.nixlore.dev>
References: <474231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474231#issuecomment-3693327338
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this test may be flaky during the switch-to-configuration call. the bot failed it on x86, my first review failed on aarch64, and subsequent aarch64 builds passed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474231 --additional-package forgejo-runner.tests`
Commit: `dddee49679638627d9fd986575ead6dce58616ae`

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
