From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texpresso: 0-unstable-2025-01-29 -> 0.1
Date: Thu, 06 Nov 2025 11:35:08 +0000
Message-ID: <437916.r3427719631@nixpkgs.nixlore.dev>
In-Reply-To: <437916@nixpkgs.nixlore.dev>
References: <437916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437916#pullrequestreview-3427719631
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not a LaTeX user. However the diff and behaviors LGTM 👍

NOTE: texpresso.tectonic is still unstable version.
```console
> nix run github:GaetanLepage/nixpkgs/e505932e78fbb4c66d005eb1644f334c0f804ca5#texpresso -- ./test/simple.tex
...
[info] document name: simple.tex
Fontconfig warning: using without calling FcInit()
texpresso logo: 512x512
[info] tectonic path: texpresso-tonic
[dvi] loading pdftex.map
note: "version 2" Tectonic command-line interface activated
...
```
https://github.com/user-attachments/assets/0a2581f5-13ee-4b5f-8a9d-0d3b9dc506c4

Tested with https://github.com/let-def/texpresso/blob/6073a336dd67e5d4fde0ded4b33580920de7f69d/test/simple.tex

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437916`
Commit: `5fb385bc0620798a1e2ece88408ff9d1afee332f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- texpresso

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- texpresso

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- texpresso

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- texpresso

Reviewed-by: kachick <kachick@users.noreply.github.com>
