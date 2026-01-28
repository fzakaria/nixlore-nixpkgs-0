From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Wed, 28 Jan 2026 20:32:26 +0000
Message-ID: <478074.c3813795473@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3813795473
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL: https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook
Thanks for pointing this out!

Applied in https://github.com/NixOS/nixpkgs/compare/37c3a511b7a0402b94d1714acb71a3113b8a5876..347b5465a5e921b3e8e9d4d80c8ffd594200ee3a

Other packages:
* home-assistant (unaffected):
  - https://github.com/NixOS/nixpkgs/blob/cc3ab37cdf40e8fa6ceacfd93821a7ac01e962c1/pkgs/servers/home-assistant/component-packages.nix#L1770-L1773
  - https://github.com/home-assistant/core/blob/bdbce57217cf681415de259ed9701c10ee74dbbb/requirements_all.txt#L961-L962
  - Already relaxes all deps: https://github.com/NixOS/nixpkgs/blob/cc3ab37cdf40e8fa6ceacfd93821a7ac01e962c1/pkgs/servers/home-assistant/default.nix#L330
* saldo (unaffected):
  - https://github.com/NixOS/nixpkgs/blob/cc3ab37cdf40e8fa6ceacfd93821a7ac01e962c1/pkgs/by-name/sa/saldo/package.nix#L58
  - Already does not depend on a specific version: https://gitlab.com/tabos/saldo/-/blob/7775aa22a0be73c45b9ad0eacf339c97fd2d2a46/requirements.txt#L1
