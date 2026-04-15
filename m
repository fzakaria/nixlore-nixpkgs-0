From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.5.8 -> 4.5.9
Date: Wed, 15 Apr 2026 18:10:39 +0000
Message-ID: <510367.c4254382558@nixpkgs.nixlore.dev>
In-Reply-To: <510367@nixpkgs.nixlore.dev>
References: <510367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510367#issuecomment-4254382558
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on `aarch64-linux` are flaky in GitHub actions it seems. Just ignore them please.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510367 -a nixosTests.mastodon`
Commit: [`b653283efcbce716f9b4abdd1dbbc1c482f16c98`](https://github.com/NixOS/nixpkgs/commit/b653283efcbce716f9b4abdd1dbbc1c482f16c98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b653283efcbce716f9b4abdd1dbbc1c482f16c98..pull/510367/head))
Merge: [`9d3e6b2b02ebbe16659c1621c873c7fadccad4e5`](https://github.com/NixOS/nixpkgs/commit/9d3e6b2b02ebbe16659c1621c873c7fadccad4e5)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24469463571

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.mastodon.remote-databases
- nixosTests.mastodon.standard

  :white_check_mark: 1 package built:

- mastodon

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.mastodon.remote-databases
- nixosTests.mastodon.standard

  :white_check_mark: 1 package built:

- mastodon
