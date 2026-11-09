From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptg: 0.6.0 -> 0.6.1
Date: Mon, 09 Nov 2026 11:24:14 +0000
Message-ID: <585229.r5825165315@nixpkgs.nixlore.dev>
In-Reply-To: <585229@nixpkgs.nixlore.dev>
References: <585229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585229#pullrequestreview-5825165315
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Requested Change

The commit message (and PR title) should be `python3Packages.cryptg: 0.6.0 -> 0.6.1` instead of `python314Packages.cryptg: 0.6.0 -> 0.6.1`.

From the [Nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/25680e22fbc55623af9a76480315920ce7b7c918/pkgs/README.md#commit-conventions):

> For package sets with multiple versions, such as `perlPackages` (aliased to `perl5Packages`) and `python3Packages` (aliased to `python313Packages` at the time of writing), please use the unversioned attribute in your commit message unless the change is specific to one version.

### LGTM

- The license still matches the upstream license.
- The upstream changes are checked (changelog or compare link).
- The package builds.
- Import check:
  - Create a shell that contains `pks.python3.withPackages(ps: [ps.cryptg])`
  - Open Python REPL
  - `import cryptg`
