From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaneuraou: 8.60 -> 9.01
Date: Fri, 07 Nov 2025 05:00:44 +0000
Message-ID: <459361.r3431653525@nixpkgs.nixlore.dev>
In-Reply-To: <459361@nixpkgs.nixlore.dev>
References: <459361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459361#pullrequestreview-3431653525
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* I've been using this version on NixOS with my overlay for the last five days, and it seems to be working well.
* I have been using a build based on this revision (https://github.com/yaneurao/YaneuraOu/commit/33dce0bfa363f63d99977c29b3d6ab40ff896138) for a total of three weeks.
* I skipped 9.0.0 because it had a problem in the `installCheckPhase`. This was fixed in the above commit.
See `https://github.com/yaneurao/YaneuraOu/issues/304#issuecomment-3405888952` for background.
* I'm not sure if we can immediately merge this major version update now.
The 25.11 release schedule said: `Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes` (2025-10-25~2025-11-12). ref: `https://github.com/NixOS/nixpkgs/issues/443568`

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459361`
Commit: `fcacfd0484bbc9e7363c5c4d62fe6c13f42159c5`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaneuraou

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaneuraou

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- yaneuraou

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- yaneuraou

Reviewed-by: kachick <kachick@users.noreply.github.com>
