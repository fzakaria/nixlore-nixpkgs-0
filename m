From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Sun, 22 Feb 2026 00:14:22 +0000
Message-ID: <492814.c3939761546@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3939761546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage damn looks like another build failure. I'm not seeing the xla on aarch64-darwin build log. Do you happen to have it?

Hash issue again :/

```
INFO: Build completed successfully, 0 total actions
buildPhase completed in 1 minutes 17 seconds
Running phase: installPhase
installPhase completed in 2 minutes 53 seconds
error: hash mismatch in fixed-output derivation '/nix/store/127hpawzsyygxf02v114dipsdqxqn2zi-xla-0-unstable-2025-01-21-deps.tar.gz.drv':
         specified: sha256-pntnj6NIADLnZ2yga7s6fE1BPkb23zZBBRs+HWiuf6o=
            got:    sha256-xaPgiab+EpPlh6qXF0aHaHO0wa42E5zFOE4jwakr1R8=
error: Cannot build '/nix/store/cb82zbb0djk0cxi2pbrdwcnv1w1r38lx-xla-0-unstable-2025-01-21.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bxnjbmcb7iy0kp7xzgzxw72pggbxqxs5-xla-0-unstable-2025-01-21
```
