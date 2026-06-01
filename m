From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.02.1-5 -> 2026.06.0-211
Date: Mon, 01 Jun 2026 16:34:09 +0000
Message-ID: <518396.c4594551906@nixpkgs.nixlore.dev>
In-Reply-To: <518396@nixpkgs.nixlore.dev>
References: <518396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518396#issuecomment-4594551906
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the wrapper needs to be updated for darwin

```
❌ github:NixOS/nixpkgs/6e7fa08c8e30e71af58e32d749b800be47041485#positron-bin
error: Cannot build '/nix/store/xmgm5ija1qrm6657ynczcxg02z9h9y16-positron-bin-2026.05.2-3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2mw2a5lpyfr24clzdwmzmddvinsfb93x-positron-bin-2026.05.2-3
       Last 25 log lines:
       > Files: 25739
       > Alternate Streams: 3916
       > Alternate Streams Size: 9402152
       > Size:       1729462809
       > Compressed: 659329413
       > source root is Positron-2026.05.2-3-arm64
       > setting SOURCE_DATE_EPOCH to timestamp 1778699395 of file "Positron-2026.05.2-3-arm64/.DS_Store"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       >
       > Builder called die: Cannot wrap '/nix/store/2mw2a5lpyfr24clzdwmzmddvinsfb93x-positron-bin-2026.05.2-3/Applications/Positron.app/Contents/Resources/app/bin/code' because it is not an executable file
       > Backtrace:
       > 7 assertExecutable /nix/store/sjvhvl7q5lg0yq60cbvvff0m5a8jb753-make-shell-wrapper-hook/nix-support/setup-hook
       > 227 wrapProgramShell /nix/store/sjvhvl7q5lg0yq60cbvvff0m5a8jb753-make-shell-wrapper-hook/nix-support/setup-hook
       > 222 wrapProgram /nix/store/sjvhvl7q5lg0yq60cbvvff0m5a8jb753-make-shell-wrapper-hook/nix-support/setup-hook
       > 1778 runPhase /nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup
       > 1828 genericBuild /nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup
       > 1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
       > 3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
       >
       For full logs, run:
         nix log /nix/store/xmgm5ija1qrm6657ynczcxg02z9h9y16-positron-bin-2026.05.2-3.drv
brodrigues@Mac ~ % 

```
