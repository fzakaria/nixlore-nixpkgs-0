From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Mon, 09 Mar 2026 04:05:41 +0000
Message-ID: <496466.c4020961517@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4020961517
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning DeterminateSystems's nix to `3.16.3` to prevent updating it to [`3.17.0`](https://github.com/DeterminateSystems/nix-src/releases/tag/v3.17.0) is also required for me:
```sh
nix flake update --override-input detsys-nix tarball+https://api.flakehub.com/f/pinned/DeterminateSystems/nix-src/3.16.3/019c8e13-4542-7edc-9244-38a597d18258/source.tar.gz
```
maybe there's a regression in their fork.
