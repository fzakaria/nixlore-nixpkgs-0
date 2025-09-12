From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.24.3 -> 1.25.0
Date: Fri, 12 Sep 2025 08:16:26 +0000
Message-ID: <442295.r3215333415@nixpkgs.nixlore.dev>
In-Reply-To: <442295@nixpkgs.nixlore.dev>
References: <442295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442295#pullrequestreview-3215333415
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* I've been using this version on NixOS with my overlay for the last four days, and it seems to be working well.
* Version 1.25.0 introduced a headless mode for configuration, so we might want to add an `installCheck` phase or a package test in a separate PR.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442295`
Commit: `9417decd4fe5efbaf187e18c2adb3e4961d32f45`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
