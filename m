From: "GustavoWidman" <GustavoWidman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctrld: init at 1.4.5
Date: Wed, 06 Aug 2025 15:57:36 +0000
Message-ID: <431210.c3160732136@nixpkgs.nixlore.dev>
In-Reply-To: <431210@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210#issuecomment-3160732136
X-GitHub-Login: GustavoWidman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, also thought i should add this (it doesn't test the modules on macos but at least i have all 4 architectures there because of some remote builders)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431210`
Commit: `2e94dcdf1adc45f377c583ade0b902ffb488cc83`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- ctrld

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- ctrld

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ctrld

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ctrld
