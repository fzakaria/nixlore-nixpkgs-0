From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: add integration tests and versionCheckHook
Date: Wed, 16 Sep 2026 02:17:42 +0000
Message-ID: <562659.c5691017889@nixpkgs.nixlore.dev>
In-Reply-To: <562659@nixpkgs.nixlore.dev>
References: <562659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562659#issuecomment-5691017889
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh also, here's the reference I used when implementing this: https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests  - upstream uses `bats` to run tests so that's what I use here 😃 ! Per the docs it's not evaluated at build time, but ofborg runs the tests any time a PR is raised that affects this package.
