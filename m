From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.34.24 -> 2.35.11
Date: Sat, 27 Jun 2026 15:33:54 +0000
Message-ID: <536046.c4818821496@nixpkgs.nixlore.dev>
In-Reply-To: <536046@nixpkgs.nixlore.dev>
References: <536046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536046#issuecomment-4818821496
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `liquidsoap` has hash mismatch. 

> 2026-06-27T15:02:55.5045160Z error: hash mismatch in fixed-output derivation '/nix/store/4nz97if37frsf5xxapmdlmpfk44b73mq-source.drv':
> 2026-06-27T15:02:55.5045954Z          specified: sha256-aNsN65phkfFM7OD4oCMl0wP3quvUquHR325DDVIqs/M=
> 2026-06-27T15:02:55.5046489Z             got:    sha256-9H0+si3JRw+NIBMWREHm4zzm4D4Asjoi6JbsJqJEpN0=
> 2026-06-27T15:02:55.5047078Z error: Cannot build '/nix/store/20b495hc825a2bhi7ichv0zakpbszwnw-liquidsoap-2.4.5.drv'.

which is, I think, the same as hydra. https://hydra.nixos.org/build/333215801

will be fixed by #534122

I have cherry picked the above PR on top of this PR. and ran build job https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28293748855

seems ok
