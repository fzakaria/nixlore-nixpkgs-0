From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: 0.1.215 -> 0.1.216
Date: Sat, 02 Aug 2025 10:31:52 +0000
Message-ID: <430159.r3080996883@nixpkgs.nixlore.dev>
In-Reply-To: <430159@nixpkgs.nixlore.dev>
References: <430159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430159#pullrequestreview-3080996883
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM 👍
```console
> ./clock-rs-x86_64-linux/bin/clock-rs --version
clock-rs v0.1.216, (C) 2024 Oughie
```
It seems that squashing the commits is the way to go here. You can decide whether to keep me as a co-author or not.
Having reviewed the [previous discussion](https://github.com/NixOS/nixpkgs/pull/372643#issuecomment-2619727789), I will leave the final call on this to the committer.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430159`
Commit: `0e55d1c0055ebb7ef7322e849434ec83d8f584ce`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clock-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clock-rs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clock-rs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- clock-rs

Reviewed-by: kachick <kachick@users.noreply.github.com>
