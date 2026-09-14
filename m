From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix interpreter paths in contrib scripts
Date: Mon, 14 Sep 2026 12:04:30 +0000
Message-ID: <553198.c5663594430@nixpkgs.nixlore.dev>
In-Reply-To: <553198@nixpkgs.nixlore.dev>
References: <553198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553198#issuecomment-5663594430
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 3d78ead5d51f5664cbf38eaae0744997769f19ef → 1e8e68e5a934df7f6591f969aae9918a59d0ff4b

Expand this for a reproducible command.
```sh
npb --base 3d78ead5d51f5664cbf38eaae0744997769f19ef --head 1e8e68e5a934df7f6591f969aae9918a59d0ff4b -p git -p gitMinimal -p gitFull -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 6 packages (2 unique)
- `git.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`

✅ → ✅ · 55 packages (21 unique)
- `git.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`
- `git.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `git`

### `aarch64-linux`

🚫 → 🚫 · 6 packages (2 unique)
- `git.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`

✅ → ✅ · 52 packages (20 unique)
- `git.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `git`

🚫 → ✅ · 3 packages (1 unique)
- `git.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`

### `aarch64-darwin`

❌ → ❌ · 3 packages
- `git.tests.withInstallCheck`
- `gitFull.tests.withInstallCheck`
- `gitMinimal.tests.withInstallCheck`

🚫 → 🚫 · 6 packages (2 unique)
- `git.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`

✅ → ✅ · 52 packages (20 unique)
- `git.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `git`
