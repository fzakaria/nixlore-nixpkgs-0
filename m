From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luci-go: drop
Date: Wed, 27 Aug 2025 07:54:00 +0000
Message-ID: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been failing to build for 5 months. It doesn't seem to be useful on its own, but only in conjunction with other packages, which are not in Nixpkgs.

From https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3225997429:

> Regarding `luci-go`, it's a dependency for more chromium-related packages I planned to contribute, but I worked on that effort on an older checkout.

There's an alternative PR to update it to unbreak the build in #437389. I suggest to drop it instead with the option to add it again, when any other package makes use of it.

Note: It also has quite long build times, it took **14 minutes** for me to actually hit the test failure. Even if successful, this build is currently a waste of resources, if unused.

Can't request him for review, thus the ping here: @zeuner

Closes #437389

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437435
base-commit: fe5af936adfd40263eb1e1fd1b27f687bf316020
