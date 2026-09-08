From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gtk-frdp: 0-unstable-2026-04-24 -> 0-unstable-2026-07-24
Date: Tue, 08 Sep 2026 21:21:56 +0000
Message-ID: <560617.c5592042775@nixpkgs.nixlore.dev>
In-Reply-To: <560617@nixpkgs.nixlore.dev>
References: <560617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560617#issuecomment-5592042775
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-frdp on darwin is an [existing failure](https://hydra.nixos.org/build/344705829).

## :x: `nixpkgs-review` result for [#560617](https://github.com/NixOS/nixpkgs/pull/560617)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 560617`
Commit: [`62440ef5b7cfca9b4bdd66de3c4a3848da6e338f`](https://github.com/NixOS/nixpkgs/commit/62440ef5b7cfca9b4bdd66de3c4a3848da6e338f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62440ef5b7cfca9b4bdd66de3c4a3848da6e338f..pull/560617/head))
Merge: [`2d6e7b1f022167cca2f94fdcbd721bf0998ebd30`](https://github.com/NixOS/nixpkgs/commit/2d6e7b1f022167cca2f94fdcbd721bf0998ebd30)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/34273968256/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gnome-connections
- gtk-frdp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gnome-connections
- gtk-frdp

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gtk-frdp
