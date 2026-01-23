From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wannier90: relax numerical thresholds
Date: Fri, 23 Jan 2026 09:40:56 +0000
Message-ID: <481917.c3789329828@nixpkgs.nixlore.dev>
In-Reply-To: <481917@nixpkgs.nixlore.dev>
References: <481917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481917#issuecomment-3789329828
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  ERROR: relative error inf greater than 5.00e-06. (Test: 3.923941084e-17.  Benchmark: 0.0.)

Wow. Testing a float to be exactly zero is ... ambitious.

> I would suggest not to modify it here in nixpkgs, but just turn off the tests completely  in NixOS-QChem.

Hm, but why are they failing specifically in NixOS-QChem? There is not a single failure on hydra.nixos.org and as far as I remember, some of them also run AMD CPUs (as does my workstation, where it also doesn't fail).
