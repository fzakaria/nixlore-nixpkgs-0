From: "cris441git" <cris441git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Thu, 01 Oct 2026 20:58:57 +0000
Message-ID: <569145.c5940418232@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-5940418232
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
error: Cannot build '/nix/store/83azp00hdysw8sq0348ch91aiiwpxy6w-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/840x4gkm7dn8p38zyz8knwhsk1zw6iwl-user-environment
error: Cannot build '/nix/store/0038197p2vsnhfw2yqkb6k9wp211vpwz-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sf8g49z938jrajh3waq4zyzz7kjgmjrv-etc
error: Cannot build '/nix/store/k1sy951y9fbr42lk9wbkz5awwl7y6g5i-nixos-system-nixos-26.11.20261001.c59305b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b9b3xchwiia4222hnljz40bjg7y9pd3z-nixos-system-nixos-26.11.20261001.c59305b
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

[cris441@nixos:~]$ 
doesnt seem to be related to that
