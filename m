From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minimal-bootstrap: Support x86_64-linux
Date: Wed, 10 Dec 2025 06:17:26 +0000
Message-ID: <469294.r3560912501@nixpkgs.nixlore.dev>
In-Reply-To: <469294@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294#pullrequestreview-3560912501
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me as well! I am very much hyped about this (series of) pull requests, thank you so much for your work!

For anyone following along, this can be tested by:
```
nix-build -I nixpkgs=https://github.com/Gskartwii/nixpkgs/archive/bootstrap-x86_64-linux.tar.gz "<nixpkgs>" -A make-minimal-bootstrap-sources
nix-build -I nixpkgs=https://github.com/Gskartwii/nixpkgs/archive/bootstrap-x86_64-linux.tar.gz "<nixpkgs>" -A minimal-bootstrap.test
```
By using `-A minimal-bootstrap --check --keep-failed` I also verified reproducibility.

Reviewed-by: iblech <iblech@users.noreply.github.com>
