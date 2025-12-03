From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerca: 0-unstable-2025-05-21 -> 0.3.3
Date: Wed, 03 Dec 2025 02:16:02 +0000
Message-ID: <453387.r3532876099@nixpkgs.nixlore.dev>
In-Reply-To: <453387@nixpkgs.nixlore.dev>
References: <453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453387#pullrequestreview-3532876099
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
> ./cerca-x86_64-linux/bin/cerca write-defaults -config "$PWD/cerca.toml" -data-dir "$PWD/data"
wrote config at ...

> ./cerca-x86_64-linux/bin/cerca -dev
Serving forum on :8277
```
https://github.com/user-attachments/assets/df6a515c-da40-4a84-928e-c13638e354e1

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453387`
Commit: `9afc0ce1ab58cbd81034b7d5ca996362356fd3b1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cerca

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cerca

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cerca

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cerca

---

I understand that we will likely transition to using the recently released stable version for the next update.

https://github.com/user-attachments/assets/54b10f54-e19f-4e3c-ae74-88cfcc043eab

Reviewed-by: kachick <kachick@users.noreply.github.com>
