From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: use upstream patch to build against Git v3
Date: Sat, 28 Nov 2026 18:20:14 +0000
Message-ID: <587608.c7243713068@nixpkgs.nixlore.dev>
In-Reply-To: <587608@nixpkgs.nixlore.dev>
References: <587608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587608#issuecomment-7243713068
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git-lfs` and `gitMinimal`; the latter because it includes `fetchgit` tests.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d4f25a3e562008648d45bcf2d70bcc7422cad84e → c9ce4080beaae69b8e63ec02544397afbda1f4e4
```sh
npb -p git-lfs -p gitMinimal -s x86_64-linux --base d4f25a3e562008648d45bcf2d70bcc7422cad84e --head c9ce4080beaae69b8e63ec02544397afbda1f4e4
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 21 packages
- `git-lfs`
- `gitMinimal.tests.buildbot-integration`
- `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `gitMinimal.tests.collect-rev`
- `gitMinimal.tests.describe-tag`
- `gitMinimal.tests.dumb-http-signed-tag`
- `gitMinimal.tests.fetchTags`
- `gitMinimal.tests.leave-git`
- `gitMinimal.tests.prefetch-git-no-add-path`
- `gitMinimal.tests.rootDir`
- `gitMinimal.tests.simple-tag`
- `gitMinimal.tests.simple`
- `gitMinimal.tests.sparseCheckoutNonConeMode`
- `gitMinimal.tests.sparseCheckout`
- `gitMinimal.tests.submodule-deep`
- `gitMinimal.tests.submodule-leave-git-deep`
- `gitMinimal.tests.submodule-leave-git`
- `gitMinimal.tests.submodule-revision-count`
- `gitMinimal.tests.submodule-simple`
- `gitMinimal.tests.withGitConfig`
- `gitMinimal`
