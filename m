From: "cris441git" <cris441git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Mon, 05 Oct 2026 17:57:51 +0000
Message-ID: <569145.c6000105091@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-6000105091
X-GitHub-Login: cris441git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cris441@nixos:~]$ sudo nixos-rebuild switch && sudo nix-collect-garbage -d
building the system configuration...
[1/12/27 built, 137 copied (590.0 MiB), 168.5 MiB DL] building source: Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/wolfssl/wolfssl[1/12/27 built, 137 copied (590.0 MiB), 168.5 MiB DL] building source: Clonin[1/12/27 built, 137 copied (590.0 MiB), 168.5 MiB DL] building source: Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/wolfssl/wolfssl'..[1/12/27 built, 137 copied (590.0 MiB), 168.5 MiB DL] building source: Cloerror: Cannot build '/nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source
       Last 25 log lines:
       >  * branch            fc93d932c8560f763f5223c0a4165cc53bceeb3f -> FETCH_HEAD
       > Switched to a new branch 'fetchgit'
       > Submodule '3rdparty/SoundTouch/soundtouch' (https://github.com/RPCS3/soundtouch.git) registered for path 'SoundTouch/soundtouch'
       > Submodule 'asmjit' (https://github.com/asmjit/asmjit.git) registered for path 'asmjit/asmjit'
       > Submodule '3rdparty/feralinteractive/feralinteractive' (https://github.com/FeralInteractive/gamemode.git) registered for path 'feralinteractive/feralinteractive'
       > Submodule '3rdparty/fusion/fusion' (https://github.com/xioTechnologies/Fusion.git) registered for path 'fusion/fusion'
       > Submodule '3rdparty/stblib/stb' (https://github.com/nothings/stb.git) registered for path 'stblib/stb'
       > Submodule '3rdparty/wolfssl' (https://github.com/wolfSSL/wolfssl.git) registered for path 'wolfssl/wolfssl'
       > Submodule '3rdparty/yaml-cpp' (https://github.com/RPCS3/yaml-cpp.git) registered for path 'yaml-cpp/yaml-cpp'
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/SoundTouch/soundtouch'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/asmjit/asmjit'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/feralinteractive/feralinteractive'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/fusion/fusion'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/stblib/stb'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/wolfssl/wolfssl'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: clone of 'https://github.com/RPCS3/yaml-cpp.git' into submodule path '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp' failed
       > Failed to clone '3rdparty/yaml-cpp/yaml-cpp'. Retry scheduled
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: clone of 'https://github.com/RPCS3/yaml-cpp.git' into submodule path '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp' failed
       > Failed to clone '3rdparty/yaml-cpp/yaml-cpp' a second time, aborting
       For full logs, run:
         nix log /nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv
error: Cannot build '/nix/store/z3icy6wywfrxl7pnm8jna7bwpd8qk2ay-rpcs3-0.0.42-unstable-2026-08-15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/98w4a80qd08jw93hfw3wr62fnkawvfrc-rpcs3-0.0.42-unstable-2026-08-15
error: Cannot build '/nix/store/nry1f34xmz8wili6nw15fb14rxvqddji-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qbajnqmpcglmrja8qscwjv76iz617995-system-path
error: Cannot build '/nix/store/qzlyaivrmbkcc1fsw480jn5grxf3fjz7-nixos-system-nixos-26.11.20261003.a7868a7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qaaaw7dr5n1l545a3c34s781smp73q91-nixos-system-nixos-26.11.20261003.a7868a7
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

[cris441@nixos:~]$ 





seems to be failing again
