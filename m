From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: phosh on tty1
Date: Sat, 30 Aug 2025 12:50:46 +0000
Message-ID: <438592.c3239244702@nixpkgs.nixlore.dev>
In-Reply-To: <438592@nixpkgs.nixlore.dev>
References: <438592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438592#issuecomment-3239244702
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Edit*: Oh damn, somewhere along the way it seems my `"--build-args=--option builders ''"` is eval'd turning into `error: flag '--option' requires 2 argument(s), but only 1 were given`.

Revised version below:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438592 --checkout commit`
Commit: `ee9f1c437d4a2c3667d0803646a0d7efd3198869`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual
