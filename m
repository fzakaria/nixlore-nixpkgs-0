From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lichess-bot: remove substituteInPlace
Date: Sun, 25 Jan 2026 14:55:52 +0000
Message-ID: <483512.r3703942129@nixpkgs.nixlore.dev>
In-Reply-To: <483512@nixpkgs.nixlore.dev>
References: <483512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483512#pullrequestreview-3703942129
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I missed the upstream changes and didn't realize this package was using `--replace` instead of `--replace-fail`.
Thank you for the catch 👍

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483512`
Commit: `6230a09d9c38b28323407c0ae2ca5ffed744a05f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- lichess-bot

Reviewed-by: kachick <kachick@users.noreply.github.com>
