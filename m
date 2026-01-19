From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.patchutils: fix build
Date: Mon, 19 Jan 2026 23:20:46 +0000
Message-ID: <479064.c3770414219@nixpkgs.nixlore.dev>
In-Reply-To: <479064@nixpkgs.nixlore.dev>
References: <479064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479064#issuecomment-3770414219
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479064`
Commit: `7517df9ddb74df819b5aa779a16a3e7d8e1c9ea7`

---
### `x86_64-linux`
```md
<details>
  <summary>:fast_forward: 5 packages marked as broken and skipped:</summary>
  <ul>
    <li>linuxKernel.packages.linux_6_18.tbs</li>
    <li>linuxKernel.packages.linux_lqx.tbs</li>
    <li>linuxKernel.packages.linux_xanmod_latest.tbs</li>
    <li>linuxKernel.packages.linux_xanmod_stable.tbs</li>
    <li>linuxKernel.packages.linux_zen.tbs</li>
  </ul>
</details>
<details>
  <summary>:x: 3 packages failed to build:</summary>
  <ul>
    <li>linuxKernel.packages.linux_6_6.tbs</li>
    <li>tests.fetchpatch2.hunks</li>
    <li>tests.testers.runCommand.bork</li>
  </ul>
</details>
<details>
  <summary>:white_check_mark: 64 packages built:</summary>
  <ul>
    <li>linuxKernel.packages.linux_5_10.tbs</li>
    <li>linuxKernel.packages.linux_5_15.tbs</li>
    <li>linuxKernel.packages.linux_6_1.tbs</li>
    <li>linuxKernel.packages.linux_6_12.tbs</li>
    <li>linuxKernel.packages.linux_hardened.tbs (linuxKernel.packages.linux_6_12_hardened.tbs)</li>
    <li>linuxKernel.packages.linux_xanmod.tbs</li>
    <li>nixpkgs-manual</li>
    <li>patchutils</li>
    <li>patchutils_0_3_3</li>
    <li>patchutils_0_4_2</li>
    <li>tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)</li>
    <li>tests.fetchFromBitbucket.withEncodedWhitespaceGit</li>
    <li>tests.fetchFromGitHub.describe-tag</li>
    <li>tests.fetchFromGitHub.fetchTags</li>
    <li>tests.fetchFromGitHub.leave-git</li>
    <li>tests.fetchFromGitHub.rootDir</li>
    <li>tests.fetchFromGitHub.sparseCheckout</li>
    <li>tests.fetchFromGitHub.sparseCheckoutNonConeMode</li>
    <li>tests.fetchFromGitHub.submodule-deep</li>
    <li>tests.fetchFromGitHub.submodule-leave-git</li>
    <li>tests.fetchFromGitHub.submodule-leave-git-deep</li>
    <li>tests.fetchFromGitHub.submodule-simple</li>
    <li>tests.fetchgit.collect-rev</li>
    <li>tests.fetchgit.describe-tag</li>
    <li>tests.fetchgit.dumb-http-signed-tag</li>
    <li>tests.fetchgit.fetchTags</li>
    <li>tests.fetchgit.leave-git</li>
    <li>tests.fetchgit.prefetch-git-no-add-path</li>
    <li>tests.fetchgit.rootDir</li>
    <li>tests.fetchgit.simple</li>
    <li>tests.fetchgit.simple-tag</li>
    <li>tests.fetchgit.sparseCheckout</li>
    <li>tests.fetchgit.sparseCheckoutNonConeMode</li>
    <li>tests.fetchgit.submodule-deep</li>
    <li>tests.fetchgit.submodule-leave-git</li>
    <li>tests.fetchgit.submodule-leave-git-deep</li>
    <li>tests.fetchgit.submodule-revision-count</li>
    <li>tests.fetchgit.submodule-simple</li>
    <li>tests.fetchgit.withGitConfig</li>
    <li>tests.fetchpatch.decode</li>
    <li>tests.fetchpatch.fileWithApostrophe</li>
    <li>tests.fetchpatch.fileWithSpace</li>
    <li>tests.fetchpatch.full</li>
    <li>tests.fetchpatch.hunks</li>
    <li>tests.fetchpatch.relative</li>
    <li>tests.fetchpatch.simple</li>
    <li>tests.fetchpatch2.decode</li>
    <li>tests.fetchpatch2.fileWithApostrophe</li>
    <li>tests.fetchpatch2.fileWithSpace</li>
    <li>tests.fetchpatch2.full</li>
    <li>tests.fetchpatch2.relative</li>
    <li>tests.fetchpatch2.simple</li>
    <li>tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)</li>
    <li>tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)</li>
    <li>tests.fetchtorrent.http-link-rqbit-unflattened</li>
    <li>tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)</li>
    <li>tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)</li>
    <li>tests.fetchtorrent.magnet-link-rqbit-unflattened</li>
    <li>tests.fetchurl.flag-appending-netrcPhase-curlOpts</li>
    <li>tests.fetchurl.flag-appending-netrcPhase-curlOptsList</li>
    <li>tests.fetchurl.header</li>
    <li>tests.haskell.cabalSdist.assumptionLocalHasDirectReference</li>
    <li>tests.haskell.cabalSdist.localHasNoDirectReference</li>
    <li>tests.prefer-remote-fetch.fetchgit</li>
  </ul>
</details>

---
<details>
<summary>Error logs: `x86_64-linux`</summary>
<details>
<summary>linuxKernel.packages.linux_6_6.tbs</summary>
<pre>  CC [M]  /build/media_build/v4l/ar0521.o
  CC [M]  /build/media_build/v4l/bt819.o
  CC [M]  /build/media_build/v4l/bt856.o
  CC [M]  /build/media_build/v4l/bt866.o
  CC [M]  /build/media_build/v4l/ccs-core.o
/build/media_build/v4l/ccs-core.c: In function &#x27;ccs_set_ctrl&#x27;:
/build/media_build/v4l/ccs-core.c:668:21: error: too many arguments to function &#x27;pm_runtime_get_if_active&#x27;; expected 1, have 2
  668 |         pm_status = pm_runtime_get_if_active(&amp;client-&gt;dev, true);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~               ~~~~
In file included from /build/media_build/v4l/ccs-core.c:22:
/nix/store/d4qwa3r77ixiqlbgg0q1ma01aazsy6qk-linux-6.6.121-dev/lib/modules/6.6.121/source/include/linux/pm_runtime.h:76:12: note: declared here
   76 | extern int pm_runtime_get_if_active(struct device *dev);
      |            ^~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/d4qwa3r77ixiqlbgg0q1ma01aazsy6qk-linux-6.6.121-dev/lib/modules/6.6.121/source/scripts/Makefile.build:243: /build/media_build/v4l/ccs-core.o] Error 1
make[3]: *** [/nix/store/d4qwa3r77ixiqlbgg0q1ma01aazsy6qk-linux-6.6.121-dev/lib/modules/6.6.121/source/Makefile:1924: /build/media_build/v4l] Error 2
make[2]: *** [/nix/store/d4qwa3r77ixiqlbgg0q1ma01aazsy6qk-linux-6.6.121-dev/lib/modules/6.6.121/source/Makefile:234: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/d4qwa3r77ixiqlbgg0q1ma01aazsy6qk-linux-6.6.121-dev/lib/modules/6.6.121/build&#x27;
make[1]: *** [Makefile:53: default] Error 2
make[1]: Leaving directory &#x27;/build/media_build/v4l&#x27;
make: *** [Makefile:26: all] Error 2</pre>
</details>
<details>
<summary>tests.fetchpatch2.hunks</summary>
<pre>structuredAttrs is enabled

trying https://github.com/openssh/openssh-portable/commit/35d5917652106aede47621bb3f64044604164043.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  4626 100  4626   0     0 100740     0  --:--:-- --:--:-- --:--:-- 102800</pre>
</details>
<details>
<summary>tests.testers.runCommand.bork</summary>
<pre>chmod: changing permissions of &#x27;./etc&#x27;: Operation not permitted
chmod: changing permissions of &#x27;./etc/ssl&#x27;: Operation not permitted
chmod: changing permissions of &#x27;./etc/ssl/certs&#x27;: Operation not permitted</pre>
</details>
</details>
