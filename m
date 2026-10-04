From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Sun, 04 Oct 2026 15:41:04 +0000
Message-ID: <544112.c5981704693@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#issuecomment-5981704693
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, sorry for the delay! Most of this looks good to me (I haven't tested it myself however), I just left some minor suggestions below

All good ! And thank you so much for the detailed review, I learned a bunch of things !

I adopted most of your suggestions, you can take a look at the unresolved ones where I left comments, but I think we're all set 👍

***

- (currently running `nixpkgs-review`, will update shortly...)
- edit 1 : there's a new problem with the prisma build (presumably because the nixpkgs rust toolchain has been updated), `error[E0659]: \`input_types\` is ambiguous``. I had to include [this patch](https://github.com/prisma/prisma-engines/commit/402865d69715ffdc161a8c07e9f534d0a69c2c73.patch) where the fix is found, see [here](https://github.com/prisma/prisma-engines/pull/4321#discussion_r1347878132) for more information.
- edit 2 : great, it works !

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package scholarsome.passthru.tests`
Commit: `5781705e6a7726f6072f087d2689895aa91e6987`

---
### `x86_64-linux`

  ✅ 1 test built:

- scholarsome.passthru.tests.scholarsome
