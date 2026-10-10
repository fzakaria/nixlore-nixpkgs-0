From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {python3Packages.,}aocd: rename to advent-of-code-data, clean up
Date: Sat, 10 Oct 2026 17:03:18 +0000
Message-ID: <572496.r5479989831@nixpkgs.nixlore.dev>
In-Reply-To: <572496@nixpkgs.nixlore.dev>
References: <572496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572496#pullrequestreview-5479989831
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both the `aocd` and `aocd-token` executables seem to run as expected with some basic testing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572496`
Commit: `feed010459eef641b4720ea351cbe044ce06c79b`

---
### `x86_64-linux`

  ⏩ 3 packages present in ofBorg's evaluation, but not found in the checkout:

- aocd
- python314Packages.aocd
- python313Packages.aocd

  ✅ 3 packages built:

- python314Packages.advent-of-code-data
- advent-of-code-data
- python313Packages.advent-of-code-data

Reviewed-by: chvp <chvp@users.noreply.github.com>
