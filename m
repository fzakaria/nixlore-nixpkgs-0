From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: follow GitHub redirects for `fetchFromGitHub`
Date: Tue, 26 May 2026 06:27:34 +0000
Message-ID: <524012.c4541108120@nixpkgs.nixlore.dev>
In-Reply-To: <524012@nixpkgs.nixlore.dev>
References: <524012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524012#issuecomment-4541108120
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524012`
Commit: [`a150999b34dad35133457d3a3239f03debf46bc1`](https://github.com/NixOS/nixpkgs/commit/a150999b34dad35133457d3a3239f03debf46bc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a150999b34dad35133457d3a3239f03debf46bc1..pull/524012/head))
Merge: [`609b9c522cb904f1de3937b31ccbb8d1b14e4d8a`](https://github.com/NixOS/nixpkgs/commit/609b9c522cb904f1de3937b31ccbb8d1b14e4d8a)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/26434929448

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tektoncd-cli-pac

  :white_check_mark: 12 packages built:

- eksctl
- flintlock
- gogcli
- isso
- nezha
- nixos-facter
- nuv
- slsk-batchdl
- tests.fetchgit.prefetch-git-no-add-path
- tinyauth
- wazero
- zincsearch

---

tektoncd-cli-pac
<pre>Building subPackage ./cmd/tkn-pac
buildPhase completed in 5 minutes 4 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/openshift-pipelines/pipelines-as-code/cmd/tkn-pac	[no test files]
checkPhase completed in 3 minutes 57 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1
shrinking /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1/bin/tkn-pac
checking for references to /build/ in /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1...
patching script interpreter paths in /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1
stripping (with command strip and flags -S -p) in  /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.41.1 in the output of the command /nix/store/m5f0wr8jv015b3ar4nb0sz3izggzz78s-tektoncd-cli-pac-0.41.1/bin/tkn-pac version
nightly</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tektoncd-cli-pac

  :white_check_mark: 12 packages built:

- eksctl
- flintlock
- gogcli
- isso
- nezha
- nixos-facter
- nuv
- slsk-batchdl
- tests.fetchgit.prefetch-git-no-add-path
- tinyauth
- wazero
- zincsearch

---

tektoncd-cli-pac
<pre>Building subPackage ./cmd/tkn-pac
buildPhase completed in 3 minutes 0 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/openshift-pipelines/pipelines-as-code/cmd/tkn-pac	[no test files]
checkPhase completed in 2 minutes 16 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1
shrinking /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1/bin/tkn-pac
checking for references to /build/ in /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1...
patching script interpreter paths in /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1
stripping (with command strip and flags -S -p) in  /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.41.1 in the output of the command /nix/store/a9biyvbn8shyw2mr8bq95np9da8vrazd-tektoncd-cli-pac-0.41.1/bin/tkn-pac version
nightly</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- nezha
- tektoncd-cli-pac
- tests.fetchpatch2.decode
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 80 packages built:

- eksctl
- gogcli
- isso
- nuv
- slsk-batchdl
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.simple-tag
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.showURLs-urls-mirrors
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.prefer-remote-fetch.fetchFromGitHub
- tests.prefer-remote-fetch.fetchgit
- tests.prefer-remote-fetch.fetchurl
- tests.prefer-remote-fetch.fetchzip
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash
- tinyauth
- wazero
- zincsearch

---

Error logs: `x86_64-darwin`

nezha
<pre>Building subPackage ./service/rpc
Building subPackage ./service/singleton
buildPhase completed in 4 minutes 2 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
go: downloading github.com/stretchr/testify v1.11.1
go: downloading github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc
go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
go: downloading gopkg.in/yaml.v3 v3.0.1
ok  	github.com/nezhahq/nezha/cmd/dashboard/controller	2.595s
ok  	github.com/nezhahq/nezha/model	1.711s
ok  	github.com/nezhahq/nezha/pkg/ddns	1.189s [no tests to run]
ok  	github.com/nezhahq/nezha/pkg/ddns/webhook	1.307s
ok  	github.com/nezhahq/nezha/pkg/i18n	0.372s
ok  	github.com/nezhahq/nezha/pkg/tsdb	2.289s
--- FAIL: TestBuildRestrictedHTTPClientPinsDialToVettedIP (0.01s)
    http_test.go:71: listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nezhahq/nezha/pkg/utils	1.000s
FAIL</pre>

tektoncd-cli-pac
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tkn-pac
buildPhase completed in 6 minutes 9 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/openshift-pipelines/pipelines-as-code/cmd/tkn-pac	[no test files]
checkPhase completed in 4 minutes 42 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-23748-1272183170/ in /nix/store/lca5s8ya9gskdfgf156wld2q62r9z8gd-tektoncd-cli-pac-0.41.1...
patching script interpreter paths in /nix/store/lca5s8ya9gskdfgf156wld2q62r9z8gd-tektoncd-cli-pac-0.41.1
stripping (with command strip and flags -S) in  /nix/store/lca5s8ya9gskdfgf156wld2q62r9z8gd-tektoncd-cli-pac-0.41.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.41.1 in the output of the command /nix/store/lca5s8ya9gskdfgf156wld2q62r9z8gd-tektoncd-cli-pac-0.41.1/bin/tkn-pac version
nightly</pre>

tests.fetchpatch2.decode
<pre>
trying https://chromium.googlesource.com/aosp/platform/external/libchrome/+/f37ae3b1a873d74182a2ac31d96742ead9c1f523^!?format=TEXT
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
error: cannot download gcc.patch-salted-ggmg8vqmj37s from any mirror</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- nezha
- tektoncd-cli-pac
- tests.fetchpatch.decode
- tests.fetchpatch2.decode
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 79 packages built:

- eksctl
- gogcli
- isso
- nuv
- slsk-batchdl
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.simple-tag
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.showURLs-urls-mirrors
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.prefer-remote-fetch.fetchFromGitHub
- tests.prefer-remote-fetch.fetchgit
- tests.prefer-remote-fetch.fetchurl
- tests.prefer-remote-fetch.fetchzip
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash
- tinyauth
- wazero
- zincsearch

---

Error logs: `aarch64-darwin`

nezha
<pre>Building subPackage ./service/rpc
Building subPackage ./service/singleton
buildPhase completed in 1 minutes 19 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
go: downloading github.com/stretchr/testify v1.11.1
go: downloading github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc
go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
go: downloading gopkg.in/yaml.v3 v3.0.1
ok  	github.com/nezhahq/nezha/cmd/dashboard/controller	0.134s
ok  	github.com/nezhahq/nezha/model	0.026s
ok  	github.com/nezhahq/nezha/pkg/ddns	0.019s [no tests to run]
ok  	github.com/nezhahq/nezha/pkg/ddns/webhook	0.018s
ok  	github.com/nezhahq/nezha/pkg/i18n	0.008s
ok  	github.com/nezhahq/nezha/pkg/tsdb	0.114s
--- FAIL: TestBuildRestrictedHTTPClientPinsDialToVettedIP (0.00s)
    http_test.go:71: listen: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nezhahq/nezha/pkg/utils	0.014s
FAIL</pre>

tektoncd-cli-pac
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tkn-pac
buildPhase completed in 1 minutes 54 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/openshift-pipelines/pipelines-as-code/cmd/tkn-pac	[no test files]
checkPhase completed in 1 minutes 36 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5309-4066772048/ in /nix/store/7nc9wml9fzzaahg29clzz9mzc19q5i6g-tektoncd-cli-pac-0.41.1...
patching script interpreter paths in /nix/store/7nc9wml9fzzaahg29clzz9mzc19q5i6g-tektoncd-cli-pac-0.41.1
stripping (with command strip and flags -S) in  /nix/store/7nc9wml9fzzaahg29clzz9mzc19q5i6g-tektoncd-cli-pac-0.41.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.41.1 in the output of the command /nix/store/7nc9wml9fzzaahg29clzz9mzc19q5i6g-tektoncd-cli-pac-0.41.1/bin/tkn-pac version
nightly</pre>

tests.fetchpatch.decode
<pre>
trying https://chromium.googlesource.com/aosp/platform/external/libchrome/+/f37ae3b1a873d74182a2ac31d96742ead9c1f523^!?format=TEXT
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
error: cannot download gcc.patch-salted-1dlw7cxrw1wm from any mirror</pre>

tests.fetchpatch2.decode
<pre>
trying https://chromium.googlesource.com/aosp/platform/external/libchrome/+/f37ae3b1a873d74182a2ac31d96742ead9c1f523^!?format=TEXT
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 503
error: cannot download gcc.patch-salted-nf0lgaadyplj from any mirror</pre>
