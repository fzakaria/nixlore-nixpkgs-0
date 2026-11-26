From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gh: 2.105.0 -> 2.106.0
Date: Thu, 26 Nov 2026 04:28:33 +0000
Message-ID: <593424.c7182627588@nixpkgs.nixlore.dev>
In-Reply-To: <593424@nixpkgs.nixlore.dev>
References: <593424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593424#issuecomment-7182627588
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1ddd5dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/1ddd5dd011c4e70d5a16e53d7237e39b1ca3491a))

Command: `nixpkgs-review pr 593424 --tests`
Commit: [`de59f753e08fe84abe50ab7edc988c04c3e345a4`](https://github.com/NixOS/nixpkgs/commit/de59f753e08fe84abe50ab7edc988c04c3e345a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de59f753e08fe84abe50ab7edc988c04c3e345a4..pull/593424/head))
Merge: [`e18b5365af52b1e29485706facb802e2365da0ee`](https://github.com/NixOS/nixpkgs/commit/e18b5365af52b1e29485706facb802e2365da0ee)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/45752121786/attempts/1

---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on release-26.05):

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-signoff
- gitfetch
- gsd
- gh-f
- gh-notify

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on release-26.05):

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-notify
- gh-f
- gh-signoff
- gitfetch
- gsd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-26.05):

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gsd
