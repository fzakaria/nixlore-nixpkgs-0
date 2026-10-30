From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: use system aws-lc and jemalloc
Date: Fri, 30 Oct 2026 02:04:14 +0000
Message-ID: <580766.r5707270843@nixpkgs.nixlore.dev>
In-Reply-To: <580766@nixpkgs.nixlore.dev>
References: <580766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580766#pullrequestreview-5707270843
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for fixing this! I didn't notice #537108 was already in `staging-next`.
I think `aws-lc` may only be needed in `checkPhase`, but that can be updated in a separate PR (I may open a PR another day).

LGTM!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580766`
Commit: `620e16de8565d354b4eada310705c69498f4473f`

---
### `x86_64-linux`

  ✅ 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
