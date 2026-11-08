From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bundle: fix build with sys libs
Date: Sun, 08 Nov 2026 01:10:18 +0000
Message-ID: <584686.c6715452735@nixpkgs.nixlore.dev>
In-Reply-To: <584686@nixpkgs.nixlore.dev>
References: <584686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584686#issuecomment-6715452735
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`db6eccd`](https://github.com/Defelo/nixpkgs-review-gha/commit/db6eccd7c2440c4a0fc98f6483e59de7662a6e11))

Command: `nixpkgs-review pr 584686 --tests`
Commit: [`735a55242fd55916b5011f14b5d6d551784acfa5`](https://github.com/NixOS/nixpkgs/commit/735a55242fd55916b5011f14b5d6d551784acfa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/735a55242fd55916b5011f14b5d6d551784acfa5..pull/584686/head))
Merge: [`e30958d835c4a8a62450208537ea0aadee98478e`](https://github.com/NixOS/nixpkgs/commit/e30958d835c4a8a62450208537ea0aadee98478e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/42414005614/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-bundle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-bundle

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages still failing to build (also failed on master):

- openlogi
- tyrolienne

  :white_check_mark: 2 tests built:

- gram.tests.remoteServerVersion
- zed-editor.tests.remoteServerVersion

  :white_check_mark: 4 packages built:

- cargo-bundle
- gopher64
- gram
- zed-editor
