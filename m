From: "Swofty-Developments" <Swofty-Developments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing-canary: init at 1.3.309
Date: Thu, 21 May 2026 23:19:00 +0000
Message-ID: <520808.c4513536436@nixpkgs.nixlore.dev>
In-Reply-To: <520808@nixpkgs.nixlore.dev>
References: <520808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520808#issuecomment-4513536436
X-GitHub-Login: Swofty-Developments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build is failing here
> 
> ```shell
> $ nix run github:nixos/nixpkgs/pull/520808/head#ryubing-canary
> ```
> 
> ```
> error: Cannot build '/nix/store/1872fmi37bfp5kd1md6n315hrxsrf6v8-ryubing-canary-1.3.287.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287
>        Last 25 log lines:
>        >   Ryujinx.Horizon.Generators -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.Graphics.Vulkan -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Spv.Generator -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.UI.LocaleGenerator -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.Horizon.Common -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.Horizon -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.Horizon.Kernel.Generators -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.HLE.Generators -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        >   Ryujinx.SDL3.Common -> /nix/store/r3zbycjlg957l9hs3jgmn2kqkh90cydh-ryubing-canary-1.3.287/lib/ryubing-canary/
>        > Finished dotnetInstallHook
>        > Running phase: gappsWrapperArgsHook
>        > Running phase: dropIconThemeCache
>        > Running phase: dotnetFixupPhase
>        >
>        > Builder called die: makeWrapper doesn't understand the arg --set SDL_VIDEODRIVER x11
>        > Backtrace:
>        > 195 makeShellWrapper /nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/nix-support/setup-hook
>        > 39 makeWrapper /nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/nix-support/setup-hook
>        > 286 wrapDotnetProgram /nix/store/in32gkyx8angdkbw1b0ycnpm8q8jvfil-dotnet-hook/nix-support/setup-hook
>        > 311 dotnetFixupPhase /nix/store/in32gkyx8angdkbw1b0ycnpm8q8jvfil-dotnet-hook/nix-support/setup-hook
>        > 1765 runPhase /nix/store/74ma22y9kdxjvvrrgz3q1dqnm8r4d99d-stdenv-linux/setup
>        > 1820 genericBuild /nix/store/74ma22y9kdxjvvrrgz3q1dqnm8r4d99d-stdenv-linux/setup
>        > 1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
>        > 3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
> ```
> 
> [ryubing-canary.log](https://github.com/user-attachments/files/28063375/ryubing-canary.log)

Apologies, I had __structuredAttrs unset locally.
