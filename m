From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 9.0.4 -> 9.1.0
Date: Wed, 27 May 2026 20:05:18 +0000
Message-ID: <524123.r4375679635@nixpkgs.nixlore.dev>
In-Reply-To: <524123@nixpkgs.nixlore.dev>
References: <524123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524123#pullrequestreview-4375679635
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tested locally on `aarch64-darwin`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524123 --package valkey`
Commit: `51f6d0a44cbf2051f267b101abd331b4fd372915`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- valkey

---

re:

> Not sure if it's preffered to backport this or not since the changes don't seem to be breaking

I am relatively new at maintaining this package, but I have noticed pattern of:

* 25.11 only has 8.x.x changes/patches
* 26.05 and later to contain 9.x.x changes/patches

So, no need to backport.

Waiting for `nixpkgs-review-gha` to complete (which will provide final approval).
