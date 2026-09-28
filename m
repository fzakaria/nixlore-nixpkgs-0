From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 10:07:03 +0000
Message-ID: <567772.r5337036565@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#pullrequestreview-5337036565
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> A downside of this approach is that if a critical security issue were to occur, backporting using a label does not work

We can always backport manually, even if it's slightly more work :sweat_smile:

Thank you, this looks great!

Merging now given the important security fix.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567772 --additional-package matrix-continuwuity_latest.tests`
Commit: `73c68ad3f5acb7ce80eac13e970de188eb268d42`

---
### `x86_64-linux`

  ✅ 2 tests built:

- matrix-continuwuity_latest.tests.version
- matrix-continuwuity_latest.tests.matrix-continuwuity

  ✅ 1 package built:

- matrix-continuwuity_latest

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
