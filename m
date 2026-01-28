From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Wed, 28 Jan 2026 18:39:17 +0000
Message-ID: <483141.c3813135487@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3813135487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage mind sharing the build log? i got a successful build on my machine, but i may have missed/forgotten something

Sure, it's a hash mismatch:
```
...
xla>  no actions running
xla> INFO: Found 4 targets...
xla> INFO: Elapsed time: 36.122s, Critical Path: 0.00s
xla> INFO: 0 processes.
xla> INFO: Build completed successfully, 0 total actions
xla> buildPhase completed in 38 seconds
xla> Running phase: installPhase
xla> installPhase completed in 48 seconds
error: hash mismatch in fixed-output derivation '/nix/store/7s676k3f9gv606wfk605syyyxpnwcxc4-xla-0-unstable-2025-01-21-deps.tar.gz.drv':
         specified: sha256-RAuLxFolfdibIBJbNZTC0evtsGNGW5K1BanyALzQg+s=
            got:    sha256-DTwfz/etr2qw/ZkCeZv03HqEIQgAbbTXDR5gUqLaHIQ=
```
