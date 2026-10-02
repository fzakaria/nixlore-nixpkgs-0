From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: 1.8.1 -> 1.9.0
Date: Fri, 02 Oct 2026 01:52:00 +0000
Message-ID: <569206.r5387535819@nixpkgs.nixlore.dev>
In-Reply-To: <569206@nixpkgs.nixlore.dev>
References: <569206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569206#pullrequestreview-5387535819
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this update!
Both the detect and non-detect cases seem to work in my local environment.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569206`
Commit: `a583a5663ae46c5b87a2899e698d24714722211f`

---
### `x86_64-linux`

  ✅ 1 package built:

- betterleaks

---
### `aarch64-linux`

  ✅ 1 package built:

- betterleaks

---
### `aarch64-darwin`

  ✅ 1 package built:

- betterleaks

---

NOTE:
I initially wondered why `vendorHash` was unchanged.

https://github.com/betterleaks/betterleaks/commit/1a591583c114e27afffeb7cbc04ba6a6048175bd
was reverted in https://github.com/betterleaks/betterleaks/commit/10234528e348f4a64f0a693df50b01589cb53933.
So go.mod was not changed in the end.

Reviewed-by: kachick <kachick@users.noreply.github.com>
