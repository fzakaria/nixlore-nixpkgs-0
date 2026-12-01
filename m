From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: update to nodejs_26
Date: Tue, 01 Dec 2026 12:35:50 +0000
Message-ID: <595997.r6131360013@nixpkgs.nixlore.dev>
In-Reply-To: <595997@nixpkgs.nixlore.dev>
References: <595997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595997#pullrequestreview-6131360013
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds reasonable, hopefully it's fixed upstream soon enough

It's a bit sad that the closure size will increase because prisma is still using nodejs 24, but I don't think it makes sense to change that either. I'll keep an eye upstream so that we can revert this when it's fixed in nodejs 24.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595997 --tests`
Commit: `22935fa4cfd4a71d0a26a9ca377d6d0f240aae70`

---
### `x86_64-linux`

  ✅ 1 test built:

- umami.tests.umami

  ✅ 1 package built:

- umami

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
