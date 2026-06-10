From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: remove functor.wrapped after deprecation phase
Date: Wed, 10 Jun 2026 14:16:14 +0000
Message-ID: <510713.r4468686175@nixpkgs.nixlore.dev>
In-Reply-To: <510713@nixpkgs.nixlore.dev>
References: <510713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510713#pullrequestreview-4468686175
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Had a quick read-through the diff, which LGTM (nice cleanup!)

The rebuilds seem reasonable, too:

**Changed packages (6)**

- [extra-container](https://search.nixos.org/packages?channel=unstable&show=extra-container&from=0&size=50&sort=relevance&type=packages&query=extra-container)
- [nixos-container](https://search.nixos.org/packages?channel=unstable&show=nixos-container&from=0&size=50&sort=relevance&type=packages&query=nixos-container)
- [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
- [nixpkgs-manual](https://search.nixos.org/packages?channel=unstable&show=nixpkgs-manual&from=0&size=50&sort=relevance&type=packages&query=nixpkgs-manual)
- [tests.lib-tests](https://search.nixos.org/packages?channel=unstable&show=tests.lib-tests&from=0&size=50&sort=relevance&type=packages&query=tests.lib-tests)
- [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

CI [builds](https://github.com/NixOS/nixpkgs/actions/runs/24535537169/job/71729636311?pr=510713) `lib/tests/release.nix`, so I'm happy nothing is fundamentally broken.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
