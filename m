From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Thu, 23 Jul 2026 19:52:38 +0000
Message-ID: <544888.r4767643694@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#pullrequestreview-4767643694
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

`heptagon` and `ocamlPackages.zelus-gtk` are both already failing on master

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544888`
Commit: `c52817175e6b471ed8d61411e9a083b823ea6004`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- heptagon
- ocamlPackages.zelus-gtk
- ocamlPackages_latest.zelus-gtk

  :white_check_mark: 10 packages built:

- advi
- glsurf
- haskell.package-list
- ocamlPackages.camlimages
- ocamlPackages.lablgtk
- ocamlPackages_latest.camlimages
- ocamlPackages_latest.lablgtk
- prooftree
- proverifWithGui
- satysfi

Reviewed-by: 0xda157 <0xda157@users.noreply.github.com>
