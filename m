From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 15:34:47 +0000
Message-ID: <460845.c4207470543@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#issuecomment-4207470543
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following when building hscolour which I thought would be a nice test case for a non trivial executable?

```
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Building with /nix/store/fzbf3vx5aj58msg6g4caav35hv3gi3r7-microhs-0.15.3.0-wrapped
ln: failed to create symbolic link '/nix/store/24xydijijbw9f9bv2qdsscn03yabs8lz-hscolour-1.25/lib/mcabal/mhs-0.15.3.0/packages/containers-0.8.pkg': File exists
```
