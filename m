From: "schrobingus" <schrobingus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Thu, 13 Aug 2026 03:36:01 +0000
Message-ID: <551264.c5275643354@nixpkgs.nixlore.dev>
In-Reply-To: <551264@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#issuecomment-5275643354
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied the aforementioned changes. `postUnpack` should be significantly cleaner now, as I pointed it to an envvar of the target path rather than extracting both. Thank you for the help! o7

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551264`
Commit: `ffe4cab9bcca3cd43f246057b2270e3d37f36fc7`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- openrct2
