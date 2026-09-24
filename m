From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitMinimal: add rust support
Date: Thu, 24 Sep 2026 15:11:16 +0000
Message-ID: <566516.c5816800932@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516#issuecomment-5816800932
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 34ab99075ac4f7e40cf037eef32cb1c360bb85e9 → 7b3b08936132e34e92b741e25789c2035f637501

Expand this for a reproducible command.
```sh
npb --base 34ab99075ac4f7e40cf037eef32cb1c360bb85e9 --head 7b3b08936132e34e92b741e25789c2035f637501 -p python3Packages.hatch-vcs -p git -p gitMinimal -p gitSVN -p gitFull -p rustc -p cargo -p cargo-auditable -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 91 packages (34 unique)
- `cargo-auditable`
- `cargo.tests.fd`
- `cargo.tests.firefox`
- `cargo.tests.ripgrep`
- `cargo.tests.thunderbird`
- `cargo.tests.wezterm`
- `cargo`
- `git.tests.buildbot-integration` = `gitSVN.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`
- `git.tests.cached-prefetch-avoids-fetch` = `gitSVN.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.collect-rev` = `gitSVN.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitSVN.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitSVN.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitSVN.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitSVN.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.prefetch-git-no-add-path` = `gitSVN.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`
- `git.tests.rootDir` = `gitSVN.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitSVN.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitSVN.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitSVN.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitSVN.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitSVN.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitSVN.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitSVN.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitSVN.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitSVN.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitSVN.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `gitSVN.tests.git-svn-version`
- `gitSVN`
- `git`
- `python3Packages.hatch-vcs`
- `rustc`

➖ → ✅ · 1 package
- `python3Packages.hatch-vcs.tests.withChecks`
