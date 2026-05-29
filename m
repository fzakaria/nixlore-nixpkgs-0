From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Fri, 29 May 2026 21:10:06 +0000
Message-ID: <513796.c4579918388@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4579918388
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's only 16 rebuilds, but I guess `kanidm` is quite intensive...?

 Changed packages (16)
- [kanidmWithSecretProvisioning_1_10](https://search.nixos.org/packages?channel=unstable&show=kanidmWithSecretProvisioning_1_10&from=0&size=50&sort=relevance&type=packages&query=kanidmWithSecretProvisioning_1_10)
- [kanidmWithSecretProvisioning_1_8](https://search.nixos.org/packages?channel=unstable&show=kanidmWithSecretProvisioning_1_8&from=0&size=50&sort=relevance&type=packages&query=kanidmWithSecretProvisioning_1_8)
- [kanidmWithSecretProvisioning_1_9](https://search.nixos.org/packages?channel=unstable&show=kanidmWithSecretProvisioning_1_9&from=0&size=50&sort=relevance&type=packages&query=kanidmWithSecretProvisioning_1_9)
- [kanidm_1_10](https://search.nixos.org/packages?channel=unstable&show=kanidm_1_10&from=0&size=50&sort=relevance&type=packages&query=kanidm_1_10)
- [kanidm_1_8](https://search.nixos.org/packages?channel=unstable&show=kanidm_1_8&from=0&size=50&sort=relevance&type=packages&query=kanidm_1_8)
- [kanidm_1_9](https://search.nixos.org/packages?channel=unstable&show=kanidm_1_9&from=0&size=50&sort=relevance&type=packages&query=kanidm_1_9)
- [nixfmt-tree](https://search.nixos.org/packages?channel=unstable&show=nixfmt-tree&from=0&size=50&sort=relevance&type=packages&query=nixfmt-tree)
- [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
- [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)
- [tests.pkgs-lib.formats](https://search.nixos.org/packages?channel=unstable&show=tests.pkgs-lib.formats&from=0&size=50&sort=relevance&type=packages&query=tests.pkgs-lib.formats)
- [tests.pkgs-lib.formats-tests](https://search.nixos.org/packages?channel=unstable&show=tests.pkgs-lib.formats-tests&from=0&size=50&sort=relevance&type=packages&query=tests.pkgs-lib.formats-tests)
- [tests.testers.lycheeLinkCheck.fail](https://search.nixos.org/packages?channel=unstable&show=tests.testers.lycheeLinkCheck.fail&from=0&size=50&sort=relevance&type=packages&query=tests.testers.lycheeLinkCheck.fail)
- [tests.testers.lycheeLinkCheck.fail-emptyDirectory](https://search.nixos.org/packages?channel=unstable&show=tests.testers.lycheeLinkCheck.fail-emptyDirectory&from=0&size=50&sort=relevance&type=packages&query=tests.testers.lycheeLinkCheck.fail-emptyDirectory)
- [tests.testers.lycheeLinkCheck.network](https://search.nixos.org/packages?channel=unstable&show=tests.testers.lycheeLinkCheck.network&from=0&size=50&sort=relevance&type=packages&query=tests.testers.lycheeLinkCheck.network)
- [tests.testers.lycheeLinkCheck.ok](https://search.nixos.org/packages?channel=unstable&show=tests.testers.lycheeLinkCheck.ok&from=0&size=50&sort=relevance&type=packages&query=tests.testers.lycheeLinkCheck.ok)
- [tests.writers.data.toml](https://search.nixos.org/packages?channel=unstable&show=tests.writers.data.toml&from=0&size=50&sort=relevance&type=packages&query=tests.writers.data.toml)

I was hoping to test them all with nixpkgs-review-gha, but they timed out.

I'll [try again](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/26662445208) with `kanidm`-related packages excluded.
