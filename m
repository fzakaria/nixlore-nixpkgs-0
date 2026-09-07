From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-26.05] pcre2: 10.46 -> 10.48
Date: Mon, 07 Sep 2026 19:09:46 +0000
Message-ID: <560233.r5134753506@nixpkgs.nixlore.dev>
In-Reply-To: <560233@nixpkgs.nixlore.dev>
References: <560233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560233#pullrequestreview-5134753506
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 399c3f1c52660ce51425e221fa59d72ddac813b6 → 6c02c72fd35580f3cd07b44090ff33f912df2fc7

Expand this for a reproducible command.
```sh
npb --base 399c3f1c52660ce51425e221fa59d72ddac813b6 --head dcc82614ef94522804ed36c2ac95fbe4679836f6 --patch dcc82614ef94522804ed36c2ac95fbe4679836f6...6c02c72fd35580f3cd07b44090ff33f912df2fc7 --no-tests -p gitMinimal -p git -p gitFull -p tests.fetchgit.simple -p gitFull.passthru.tests.git-svn-version -p pcre2 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages
- `gitFull.passthru.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `git`
- `pcre2`
- `tests.fetchgit.simple`

Reviewed-by: me-and <me-and@users.noreply.github.com>
