From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Fri, 05 Sep 2025 17:26:57 +0000
Message-ID: <434821.r3190253275@nixpkgs.nixlore.dev>
In-Reply-To: <434821@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#pullrequestreview-3190253275
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build works for all platforms, and the gpg python package imports fine (that's the extend to which I tested)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434821`
Commit: `6d3d9c17c57a1cac5d08b106815d7612cd2d119b`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gpgme2
- gpgme2.dev
- gpgme2.info
- gpgmepp
- python312Packages.gpgmepy
- python313Packages.gpgmepy

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gpgme2
- gpgme2.dev
- gpgme2.info
- gpgmepp
- python312Packages.gpgmepy
- python313Packages.gpgmepy

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- gpgme2
- gpgme2.dev
- gpgme2.info
- gpgmepp
- python312Packages.gpgmepy
- python313Packages.gpgmepy

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- gpgme2
- gpgme2.dev
- gpgme2.info
- gpgmepp
- python312Packages.gpgmepy
- python313Packages.gpgmepy

Reviewed-by: dwt <dwt@users.noreply.github.com>
