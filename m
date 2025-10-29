From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio_rs: 0.6.0 -> 0.6.1
Date: Wed, 29 Oct 2025 11:22:29 +0000
Message-ID: <453247.r3392825458@nixpkgs.nixlore.dev>
In-Reply-To: <453247@nixpkgs.nixlore.dev>
References: <453247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453247#pullrequestreview-3392825458
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I noticed the hardcoded account `Joe` when running the first execution without config.
However I can ignore it in this PR, this seems to be an existing behavior, as it doesn't appear related to this version update.
```console
> ./bin/portfolio_rs config
Your config file is located here:
/home/kachick/.config/portfolio/config.yml

> ./bin/portfolio_rs balances
Error reading file: /home/Joe/portfolio.json
```
https://github.com/MarkusZoppelt/portfolio_rs/blob/d0e95cea6bf5fc2a2d20ebd1eb8a59036403dd2b/src/main.rs#L24

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453247`
Commit: `67b35c4275cb3c91964b9886a9d00cca081cd336`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- portfolio_rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- portfolio_rs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- portfolio_rs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- portfolio_rs

Reviewed-by: kachick <kachick@users.noreply.github.com>
