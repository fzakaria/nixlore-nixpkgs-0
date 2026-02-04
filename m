From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/meta-maintainers: set option as internal
Date: Wed, 04 Feb 2026 11:16:01 +0000
Message-ID: <482766.r3750459666@nixpkgs.nixlore.dev>
In-Reply-To: <482766@nixpkgs.nixlore.dev>
References: <482766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482766#pullrequestreview-3750459666
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is very clearly a `home-manager` bug that is also only encountered with a third-party distribution of Nix. There is no reason to alter Nixpkgs needlessly when the fix to that issue should be in `home-manager`'s consumption of the maintainer module system or in their docs generator.

Additionally, please heed our [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) for future contributions to Nixpkgs.
