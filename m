From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql19Packages.vectorchord: fix build; cargo-pgrx_0_19_4: init at 0.19.4
Date: Sun, 22 Nov 2026 22:24:31 +0000
Message-ID: <591118.r6014846199@nixpkgs.nixlore.dev>
In-Reply-To: <591118@nixpkgs.nixlore.dev>
References: <591118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591118#pullrequestreview-6014846199
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see, sounds like a good plan. I'll keep an eye on Immich as well to see what they do.

If this doesn't break anything then it seems fine to me, tests seem to be passing at least and the patch looks reasonable, but I'm not familiar with the codebase enough to say for sure

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591118 --tests --package postgresql19Packages.vectorchord --package postgresql18Packages.vectorchord`
Commit: `caba8f5acb5c2ce4202810b96ae4da9abe8f1768`

---
### `x86_64-linux`

  ✅ 2 tests built:

- postgresql18Packages.vectorchord.tests.extension
- postgresql19Packages.vectorchord.tests.extension

  ✅ 2 packages built:

- postgresql18Packages.vectorchord
- postgresql19Packages.vectorchord

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
