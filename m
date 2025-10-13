From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `sha256 = <SRI>` with `hash` in fetchpatch calls
Date: Mon, 13 Oct 2025 08:32:59 +0000
Message-ID: <451575.r3330473071@nixpkgs.nixlore.dev>
In-Reply-To: <451575@nixpkgs.nixlore.dev>
References: <451575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451575#pullrequestreview-3330473071
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, ci reports the following rebuilds:

[nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
[tests.fetchgit.prefetch-git-no-add-path](https://search.nixos.org/packages?channel=unstable&show=tests.fetchgit.prefetch-git-no-add-path&from=0&size=50&sort=relevance&type=packages&query=tests.fetchgit.prefetch-git-no-add-path)
[tests.fetchtorrent.http-link](https://search.nixos.org/packages?channel=unstable&show=tests.fetchtorrent.http-link&from=0&size=50&sort=relevance&type=packages&query=tests.fetchtorrent.http-link)
[tests.fetchtorrent.http-link-transmission](https://search.nixos.org/packages?channel=unstable&show=tests.fetchtorrent.http-link-transmission&from=0&size=50&sort=relevance&type=packages&query=tests.fetchtorrent.http-link-transmission)
[tests.fetchtorrent.magnet-link](https://search.nixos.org/packages?channel=unstable&show=tests.fetchtorrent.magnet-link&from=0&size=50&sort=relevance&type=packages&query=tests.fetchtorrent.magnet-link)
[tests.fetchtorrent.magnet-link-transmission](https://search.nixos.org/packages?channel=unstable&show=tests.fetchtorrent.magnet-link-transmission&from=0&size=50&sort=relevance&type=packages&query=tests.fetchtorrent.magnet-link-transmission)
[tests.haskell.cabalSdist.assumptionLocalHasDirectReference](https://search.nixos.org/packages?channel=unstable&show=tests.haskell.cabalSdist.assumptionLocalHasDirectReference&from=0&size=50&sort=relevance&type=packages&query=tests.haskell.cabalSdist.assumptionLocalHasDirectReference)
[tests.haskell.cabalSdist.localHasNoDirectReference](https://search.nixos.org/packages?channel=unstable&show=tests.haskell.cabalSdist.localHasNoDirectReference&from=0&size=50&sort=relevance&type=packages&query=tests.haskell.cabalSdist.localHasNoDirectReference)
[tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
