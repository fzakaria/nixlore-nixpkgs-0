From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Thu, 25 Dec 2025 09:53:08 +0000
Message-ID: <461178.c3691245942@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3691245942
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461178`
Commit: `4a403483cb0660422c625f482507d574dd06481c`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- colima
- lima
- lima-additional-guestagents
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- colima
- lima
- lima-additional-guestagents
- nixpkgs-manual

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- colima
- lima
- lima-additional-guestagents
- nixpkgs-manual

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- colima
- lima
- lima-additional-guestagents
- nixpkgs-manual

---
```console
> uname -sm
Linux x86_64

> nix-build --attr pkgs.lima.passthru.tests
building '/nix/store/4ixi8lqfz8qzyrj411yqfhsdk88zlqh2-equal-contents-limactl-also-detects-additional-guest-agents-if-specified.drv'...
Checking:
limactl also detects additional guest agents if specified
expected /nix/store/g9p277abkchs6ix9pxlr6ngy519hdiri-expected and actual /nix/store/653prnb1m356pjqsj3cya05q3lbn90bd-actual match.
OK
/nix/store/f3hy5r5wynn5b4s96xs35jv9rf11z2hs-equal-contents-limactl-also-detects-additional-guest-agents-if-specified
/nix/store/yvh4zbr2cp3543wzwjq4j8waci4zrsrq-equal-contents-limactl-only-detects-host-s-architecture-guest-agent-by-default
```
