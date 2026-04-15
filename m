From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Wed, 15 Apr 2026 16:45:20 +0000
Message-ID: <509615.c4253852653@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#issuecomment-4253852653
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the other PR was about the driver itself. this here tests each and every testScript.
> 
> I'm talking about the `.driver` attribute each test has. When this builds, the test script is OK.
> 
> My proposal is to evaluate the `allDrivers` attribute from `nixos/release.nix` with `nix-eval-jobs` (with some max memory limit set such that you don't OOM) and then build the resulting derivations in batches.

thank you for clarifying. yes, totally makes sense!
