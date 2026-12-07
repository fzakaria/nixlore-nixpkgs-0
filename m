From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,,SVN,Full}{2,3}: init at 2.56.1
Date: Mon, 07 Dec 2026 17:45:24 +0000
Message-ID: <598842.c7490860115@nixpkgs.nixlore.dev>
In-Reply-To: <598842@nixpkgs.nixlore.dev>
References: <598842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598842#issuecomment-7490860115
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 0239e8531fa85b5e6c75eb4bac462c20a9aae230 → e1bf870967072685727a2d76482ae24c9aaf82a5
```sh
npb -s aarch64-linux --base 0239e8531fa85b5e6c75eb4bac462c20a9aae230 --head e1bf870967072685727a2d76482ae24c9aaf82a5
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nixpkgs-manual`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 164 packages (31 unique)
- `git2.tests.buildbot-integration` = `git3.tests.buildbot-integration` = `gitSVN2.tests.buildbot-integration` = `gitSVN3.tests.buildbot-integration` = `gitFull2.tests.buildbot-integration` = `gitFull3.tests.buildbot-integration` = `gitMinimal2.tests.buildbot-integration` = `gitMinimal3.tests.buildbot-integration`
- `git2.tests.cached-prefetch-avoids-fetch` = `git3.tests.cached-prefetch-avoids-fetch` = `gitSVN2.tests.cached-prefetch-avoids-fetch` = `gitSVN3.tests.cached-prefetch-avoids-fetch` = `gitFull2.tests.cached-prefetch-avoids-fetch` = `gitFull3.tests.cached-prefetch-avoids-fetch` = `gitMinimal2.tests.cached-prefetch-avoids-fetch` = `gitMinimal3.tests.cached-prefetch-avoids-fetch`
- `git2.tests.collect-rev` = `git3.tests.collect-rev` = `gitSVN2.tests.collect-rev` = `gitSVN3.tests.collect-rev` = `gitFull2.tests.collect-rev` = `gitFull3.tests.collect-rev` = `gitMinimal2.tests.collect-rev` = `gitMinimal3.tests.collect-rev`
- `git2.tests.describe-tag` = `git3.tests.describe-tag` = `gitSVN2.tests.describe-tag` = `gitSVN3.tests.describe-tag` = `gitFull2.tests.describe-tag` = `gitFull3.tests.describe-tag` = `gitMinimal2.tests.describe-tag` = `gitMinimal3.tests.describe-tag`
- `git2.tests.dumb-http-signed-tag` = `git3.tests.dumb-http-signed-tag` = `gitSVN2.tests.dumb-http-signed-tag` = `gitSVN3.tests.dumb-http-signed-tag` = `gitFull2.tests.dumb-http-signed-tag` = `gitFull3.tests.dumb-http-signed-tag` = `gitMinimal2.tests.dumb-http-signed-tag` = `gitMinimal3.tests.dumb-http-signed-tag`
- `git2.tests.fetchTags` = `git3.tests.fetchTags` = `gitSVN2.tests.fetchTags` = `gitSVN3.tests.fetchTags` = `gitFull2.tests.fetchTags` = `gitFull3.tests.fetchTags` = `gitMinimal2.tests.fetchTags` = `gitMinimal3.tests.fetchTags`
- `git2.tests.leave-git` = `git3.tests.leave-git` = `gitSVN2.tests.leave-git` = `gitSVN3.tests.leave-git` = `gitFull2.tests.leave-git` = `gitFull3.tests.leave-git` = `gitMinimal2.tests.leave-git` = `gitMinimal3.tests.leave-git`
- `git2.tests.prefetch-git-no-add-path` = `git3.tests.prefetch-git-no-add-path` = `gitSVN2.tests.prefetch-git-no-add-path` = `gitSVN3.tests.prefetch-git-no-add-path` = `gitFull2.tests.prefetch-git-no-add-path` = `gitFull3.tests.prefetch-git-no-add-path` = `gitMinimal2.tests.prefetch-git-no-add-path` = `gitMinimal3.tests.prefetch-git-no-add-path`
- `git2.tests.rootDir` = `git3.tests.rootDir` = `gitSVN2.tests.rootDir` = `gitSVN3.tests.rootDir` = `gitFull2.tests.rootDir` = `gitFull3.tests.rootDir` = `gitMinimal2.tests.rootDir` = `gitMinimal3.tests.rootDir`
- `git2.tests.simple-tag` = `git3.tests.simple-tag` = `gitSVN2.tests.simple-tag` = `gitSVN3.tests.simple-tag` = `gitFull2.tests.simple-tag` = `gitFull3.tests.simple-tag` = `gitMinimal2.tests.simple-tag` = `gitMinimal3.tests.simple-tag`
- `git2.tests.simple` = `git3.tests.simple` = `gitSVN2.tests.simple` = `gitSVN3.tests.simple` = `gitFull2.tests.simple` = `gitFull3.tests.simple` = `gitMinimal2.tests.simple` = `gitMinimal3.tests.simple`
- `git2.tests.sparseCheckoutNonConeMode` = `git3.tests.sparseCheckoutNonConeMode` = `gitSVN2.tests.sparseCheckoutNonConeMode` = `gitSVN3.tests.sparseCheckoutNonConeMode` = `gitFull2.tests.sparseCheckoutNonConeMode` = `gitFull3.tests.sparseCheckoutNonConeMode` = `gitMinimal2.tests.sparseCheckoutNonConeMode` = `gitMinimal3.tests.sparseCheckoutNonConeMode`
- `git2.tests.sparseCheckout` = `git3.tests.sparseCheckout` = `gitSVN2.tests.sparseCheckout` = `gitSVN3.tests.sparseCheckout` = `gitFull2.tests.sparseCheckout` = `gitFull3.tests.sparseCheckout` = `gitMinimal2.tests.sparseCheckout` = `gitMinimal3.tests.sparseCheckout`
- `git2.tests.submodule-deep` = `git3.tests.submodule-deep` = `gitSVN2.tests.submodule-deep` = `gitSVN3.tests.submodule-deep` = `gitFull2.tests.submodule-deep` = `gitFull3.tests.submodule-deep` = `gitMinimal2.tests.submodule-deep` = `gitMinimal3.tests.submodule-deep`
- `git2.tests.submodule-leave-git-deep` = `git3.tests.submodule-leave-git-deep` = `gitSVN2.tests.submodule-leave-git-deep` = `gitSVN3.tests.submodule-leave-git-deep` = `gitFull2.tests.submodule-leave-git-deep` = `gitFull3.tests.submodule-leave-git-deep` = `gitMinimal2.tests.submodule-leave-git-deep` = `gitMinimal3.tests.submodule-leave-git-deep`
- `git2.tests.submodule-leave-git` = `git3.tests.submodule-leave-git` = `gitSVN2.tests.submodule-leave-git` = `gitSVN3.tests.submodule-leave-git` = `gitFull2.tests.submodule-leave-git` = `gitFull3.tests.submodule-leave-git` = `gitMinimal2.tests.submodule-leave-git` = `gitMinimal3.tests.submodule-leave-git`
- `git2.tests.submodule-revision-count` = `git3.tests.submodule-revision-count` = `gitSVN2.tests.submodule-revision-count` = `gitSVN3.tests.submodule-revision-count` = `gitFull2.tests.submodule-revision-count` = `gitFull3.tests.submodule-revision-count` = `gitMinimal2.tests.submodule-revision-count` = `gitMinimal3.tests.submodule-revision-count`
- `git2.tests.submodule-simple` = `git3.tests.submodule-simple` = `gitSVN2.tests.submodule-simple` = `gitSVN3.tests.submodule-simple` = `gitFull2.tests.submodule-simple` = `gitFull3.tests.submodule-simple` = `gitMinimal2.tests.submodule-simple` = `gitMinimal3.tests.submodule-simple`
- `git2.tests.withGitConfig` = `git3.tests.withGitConfig` = `gitSVN2.tests.withGitConfig` = `gitSVN3.tests.withGitConfig` = `gitFull2.tests.withGitConfig` = `gitFull3.tests.withGitConfig` = `gitMinimal2.tests.withGitConfig` = `gitMinimal3.tests.withGitConfig`
- `git2`
- `git3`
- `gitFull2.tests.git-svn-version`
- `gitFull2`
- `gitFull3.tests.git-svn-version`
- `gitFull3`
- `gitMinimal2`
- `gitMinimal3`
- `gitSVN2.tests.git-svn-version`
- `gitSVN2`
- `gitSVN3.tests.git-svn-version`
- `gitSVN3`
