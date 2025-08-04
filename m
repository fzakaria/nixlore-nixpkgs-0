From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeekstd: 0.4.0 -> 0.4.1
Date: Mon, 04 Aug 2025 10:42:22 +0000
Message-ID: <430866.r3083627706@nixpkgs.nixlore.dev>
In-Reply-To: <430866@nixpkgs.nixlore.dev>
References: <430866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430866#pullrequestreview-3083627706
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
> seq 20000 | ./results/zeekstd-x86_64-linux/bin/zeekstd compress -o numbers.txt.zst
STDIN : 24.70% ( 106.34 KiB => 26.26 KiB, numbers.txt.zst)
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430866`
Commit: `7c8d2c388d58d73dca205a4a831eb76f5d62df9d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeekstd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zeekstd

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zeekstd

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zeekstd

Reviewed-by: kachick <kachick@users.noreply.github.com>
