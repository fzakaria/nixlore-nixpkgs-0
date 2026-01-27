From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Tue, 27 Jan 2026 05:50:31 +0000
Message-ID: <484145.c3803250596@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3803250596
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484145`
Commit: `86b51a64a508dbc01f682314891ce5d17d5152f1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- vinegar
- winbox (winbox3)

  :white_check_mark: 54 packages built:

- ankama-launcher
- exactaudiocopy
- iscc
- ltspice
- opentrack
- pipelight
- playonlinux
- q4wine
- slushload
- synthesia
- vkd3d
- vkd3d-proton
- vkd3d-proton.dev
- vkd3d.dev
- vkd3d.lib
- vtfedit
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.full, wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- winePackages.fonts (wine64Packages.fonts, wineWow64Packages.fonts, wineWowPackages.fonts)
- wine64Packages.minimal
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull
- winePackages.base (winePackages.stable)
- winePackages.minimal
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.minimal
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.wayland
- wineWowPackages.waylandFull
- wineasio

---

Error logs: `x86_64-linux`

winbox
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}

Builder called die: Cannot wrap &#x27;/nix/store/gaqahcq07fkflyjlbfh9ws1zba999l0b-wine-wow-11.0/bin/wine64&#x27; because it is not an executable file
Backtrace:
10 assertExecutable /nix/store/4vlbi84gav86y4mrs96y78wq71y3zpj2-make-binary-wrapper-hook/nix-support/setup-hook
47 makeBinaryWrapper /nix/store/4vlbi84gav86y4mrs96y78wq71y3zpj2-make-binary-wrapper-hook/nix-support/setup-hook
40 makeWrapper /nix/store/4vlbi84gav86y4mrs96y78wq71y3zpj2-make-binary-wrapper-hook/nix-support/setup-hook
1771 runPhase /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup
1820 genericBuild /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
