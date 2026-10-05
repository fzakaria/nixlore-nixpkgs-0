From: "cris441git" <cris441git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Mon, 05 Oct 2026 20:28:36 +0000
Message-ID: <569145.c6002343482@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-6002343482
X-GitHub-Login: cris441git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cris441@nixos:~]$ sudo nixos-rebuild switch && sudo nix-collect-garbage -d
building the system configuration...
error: Cannot build '/nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source
       Last 12 log lines:
       > structuredAttrs is enabled
       > exporting https://github.com/RPCS3/rpcs3.git (rev fc93d932c8560f763f5223c0a4165cc53bceeb3f) into /nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source
       > Initialized empty Git repository in /nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/.git/
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: the remote end hung up unexpectedly
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > Unable to checkout fc93d932c8560f763f5223c0a4165cc53bceeb3f from https://github.com/RPCS3/rpcs3.git.
       For full logs, run:
         nix log /nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv
error: Cannot build '/nix/store/z3icy6wywfrxl7pnm8jna7bwpd8qk2ay-rpcs3-0.0.42-unstable-2026-08-15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/98w4a80qd08jw93hfw3wr62fnkawvfrc-rpcs3-0.0.42-unstable-2026-08-15
error: Cannot build '/nix/store/m5p3lf8sg9jmniv72ml133ywp5yhv0cg-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/33lzzv9xnsnqamrwxdfscjdr5a2q40dq-user-environment
error: Cannot build '/nix/store/8f2z1zs68sc2cfnfwfpri9aafp9wy30a-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ag2fnx1pvq59862aycfpv0gwmnbbqs2q-etc
error: Cannot build '/nix/store/61hgspb6x5c1dfxarf2x8gf3m543q8p7-nixos-system-nixos-26.11.20261003.a7868a7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rkp0vy06p88p9133ijp8f8ll5fd8135n-nixos-system-nixos-26.11.20261003.a7868a7
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

[cris441@nixos:~]$ 

hmmmmmmm
