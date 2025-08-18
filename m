From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:31:22 +0000
Message-ID: <433873.rc2281168869@nixpkgs.nixlore.dev>
In-Reply-To: <433873.patch.4231ca859b36@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.patch.4231ca859b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2281168869
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

You will need three separate commits for this PR:

1. `maintainers: add k2on` for the changes to the `maintainer-list.nix` file.
2. `zero-cache: init at 0.23.2025081401` for the package added to `pkgs/by-name`.
3. `nixos/zero-cache: init` for the actual module in `nixos/modules/...`.

Please review our [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) for more information. Don't forget to squash your intermediate/`fixup` commits. Do not use the `feat`/`chore`/`fix` nomenclature from Conventional Commits.
