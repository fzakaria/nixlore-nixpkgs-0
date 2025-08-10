From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 5.2.2 -> 5.2.5
Date: Sun, 10 Aug 2025 18:34:58 +0000
Message-ID: <431663.r3103712390@nixpkgs.nixlore.dev>
In-Reply-To: <431663@nixpkgs.nixlore.dev>
References: <431663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431663#pullrequestreview-3103712390
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed the build on Linux x86_64 and aarch64, quickly started the binaries it looks fine.

The NixOS test likely need some work, the backdoor service fails to start because `stty` cannot be found but that's unrelated to this PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431663`
Commit: `9138b45a0fd3a438b7153bf26e695a3828ef949b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdns-recursor

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
