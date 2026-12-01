From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-26.11] awscli: deprecate and mark for removal in 27.05
Date: Tue, 01 Dec 2026 05:50:23 +0000
Message-ID: <595951.c7302193061@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951#issuecomment-7302193061
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595951`
Commit: [`33545dc9687823109ac4f26f28b30a78564ec770`](https://github.com/NixOS/nixpkgs/commit/33545dc9687823109ac4f26f28b30a78564ec770) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33545dc9687823109ac4f26f28b30a78564ec770..pull/595951/head))
Merge: [`0e5be98088435aed7ca68c07f23d371c40474dae`](https://github.com/NixOS/nixpkgs/commit/0e5be98088435aed7ca68c07f23d371c40474dae)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/46584860241/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 5 packages built:

- awscli
- nixpkgs-manual
- iceshelf
- git-remote-codecommit
- pacu

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 5 packages built:

- awscli
- git-remote-codecommit
- pacu
- iceshelf
- nixpkgs-manual

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- awscli
- git-remote-codecommit
- iceshelf
- nixpkgs-manual
- pacu
