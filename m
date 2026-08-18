From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] haskellPackages.*: drop some inactive maintainers
Date: Tue, 18 Aug 2026 08:31:39 +0000
Message-ID: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As announced in https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4864848929, this PR drops some of the inactive maintainers to reduce the number of packages that we need to consider "maintained" on hackage bumps.

There are certainly more inactive maintainers, I just looked at those who did not react to the current haskell-updates PR and then looked at their respective history. I then removed *all* of their packages, even when they were only pinged for *some* of the packages.

We might want to adopt some of the package with either the haskell team or individually.

Pinging the removed maintainers, just to make them aware of the change. I do not intend to wait for their response - changes can always be reversed later, if a point can be made why they should.

@raehik @nomeata @arcz @Gabriella439 @dalpd @poscat0x04 @cdepillabout @thoughtpolice @Anton-Latukha @dschrempf @ivanbrennan @peti 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553837
base-commit: 6d4cf664be497d7bf8872e926113cef7896028dd
