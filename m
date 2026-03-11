From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Wed, 11 Mar 2026 13:45:09 +0000
Message-ID: <493203.c4039329234@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203#issuecomment-4039329234
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be able to verify with nix-build -A haskellPackages.foo --check --option sandbox false

Huh, this sentence confuses even me. I meant that one can
1. build with sandbox disabled to get all the deps sorted out
2. build with sandbox enabled to reproduce the error (with `--check`)
3. build with sandbox enabled and this commit
