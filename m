From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.exfat-raw: init at 0.1.2
Date: Fri, 29 May 2026 13:44:06 +0000
Message-ID: <524550.c4575893858@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550#issuecomment-4575893858
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @RossSmyth.

The upstream repository at https://github.com/MBanucu/exfat-raw already ships a `default.nix` (at `nix/exfat-raw/default.nix`) used by its `flake.nix`. The nixpkgs derivation follows the standard Python package pattern (`buildPythonPackage` + `fetchFromGitHub`) found in `pkgs/development/python-modules/` and is registered in `pkgs/top-level/python-packages.nix`.

Could you point out which specific guideline(s) the current approach violates? Happy to adjust.
