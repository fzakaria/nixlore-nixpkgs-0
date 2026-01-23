From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] edhm-ui: init at 3.0.63
Date: Fri, 23 Jan 2026 07:30:06 +0000
Message-ID: <482955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482955
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `edhm-ui`, a GUI HUD mod manager for Elite Dangerous, at version 3.0.63. Closes #440557, which this is based off. Quoting from the original PR:

> **What the application does:**
>
> * Provides a user-friendly interface for installing and configuring HUD color themes
> * Manages HUD modifications for both Elite Dangerous: Horizons and Odyssey expansions
> * Includes preset HUD configurations and custom theme creation tools
> * Handles mod installation, backup, and restoration functionality
>
> This package enables NixOS users to edit their HUD in Elite Dangerous more interactively, with a GUI, stopping them from needing to manually edit GraphicsConfiguration.xml within the game files.
>
> **Redistribution Permission**: The copyright holder Fred89210 has granted explicit permission for EDHM
> to be redistributed as part of the EDHM-UI package in Nixpkgs (see REDISTRIBUTION_EXCEPTION.md in the
> EDHM repository).

As a courtesy, I have included the author of the original PR as a maintainer. Let me know if I should undo this.

~~There are some known issues.~~ All are now resolved or turned out to be non-issues, so I have removed this section.

You might notice that, between the original and this PR, almost the entirety of the `runDependencies` have disappeared. I found out that I can do this, and as far as I can tell it hasn't broken anything, which has left me frankly very confused. Any pointers here would be appreciated.

cc. @RossSmyth as the reviewer of the original PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482955
base-commit: aad9ab119a7d0e28dec7c21a953400997ea0990a
