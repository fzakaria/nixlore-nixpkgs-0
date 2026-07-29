From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{cached-property,py-evm,web3}: fix Python 3.14 build
Date: Wed, 29 Jul 2026 11:22:34 +0000
Message-ID: <547026.r4807478355@nixpkgs.nixlore.dev>
In-Reply-To: <547026@nixpkgs.nixlore.dev>
References: <547026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547026#pullrequestreview-4807478355
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- echidna needs py-evm to build on python3.14 which is outside the scope of this PR.
- datauri is failing to build on hydra https://hydra.nixos.org/build/338785412
- gdsfactory depends on kfactory
- kfactory is faling to build on hydra https://hydra.nixos.org/build/338759720
- mmcv and mmengine depends on mlflow-tracing which is failing to build on hydra https://hydra.nixos.org/build/339924874
- strictdoc depends on python-tree-sitter-cpp which is failing to build on hydra https://hydra.nixos.org/build/338807636
- rimsort depends on steamworkspy which is failing to build on my machine but that is outside the scope of this PR.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
