From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gzdoom,uzdoom,zmusic: change dynamic linking to static
Date: Sun, 06 Sep 2026 17:49:03 +0000
Message-ID: <560575.r5126122997@nixpkgs.nixlore.dev>
In-Reply-To: <560575@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575#pullrequestreview-5126122997
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the contribution!

`uzdoom` on Linux working well with these changes. Tested SIGIL with the Buckethead soundtrack and an SC-55 musicpack. Both worked as expected.

## :white_check_mark: `nixpkgs-review` result for [#560575](https://github.com/NixOS/nixpkgs/pull/560575)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560575`
Commit: [`2fbcafeefba37f69ee57a05064e52448dcca5c04`](https://github.com/NixOS/nixpkgs/commit/2fbcafeefba37f69ee57a05064e52448dcca5c04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fbcafeefba37f69ee57a05064e52448dcca5c04..pull/560575/head))
Merge: [`03b8486016a07b72ae84abf51c291f9747806f90`](https://github.com/NixOS/nixpkgs/commit/03b8486016a07b72ae84abf51c291f9747806f90)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/34046428120/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gzdoom
- raze
- uzdoom
- zmusic

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gzdoom
- uzdoom
- zmusic

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- gzdoom
- uzdoom
- zmusic

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
