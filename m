From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] serverpod_cli: 3.4.13 -> 4.0.3
Date: Tue, 29 Sep 2026 15:55:30 +0000
Message-ID: <568307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568307
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KristijanZic
I tried to update serverpod_cli in nixpkgs and got this error :
```bash
$ ./update.sh
these 2 paths will be fetched (131.1 KiB download, 861.1 KiB unpacked):
  /nix/store/q95l06z4aq0bn38y3a94jqrjas9610f2-common-updater-scripts
  /nix/store/fhq0qr9jybcyc1ajdz54vjv5sj9qjpx8-python3.14-nix-prefetch-github-7.1.0
copying path '/nix/store/q95l06z4aq0bn38y3a94jqrjas9610f2-common-updater-scripts' from 'https://cache.nixos.org'...
copying path '/nix/store/fhq0qr9jybcyc1ajdz54vjv5sj9qjpx8-python3.14-nix-prefetch-github-7.1.0' from 'https://cache.nixos.org'...
Checking for latest serverpod version...
Updating serverpod_cli from 3.4.13 to 4.0.3
Prefetching source for 4.0.3...
Prefetch output: {
    "owner": "serverpod",
    "repo": "serverpod",
    "rev": "478668ee43ead562596f43128522200468588ecb",
    "hash": "sha256-ZdYHYaNpPicNxce7P4Z6VYM1dKgEniSowGbccg2Tqjc="
}
New hash: sha256-ZdYHYaNpPicNxce7P4Z6VYM1dKgEniSowGbccg2Tqjc=
error: path '/home/eymeric/code_bidouille/projet/nixpkgs/pkgs/by-name/se/serverpod_cli/default.nix' does not exist
error: path '/home/eymeric/code_bidouille/projet/nixpkgs/pkgs/by-name/se/serverpod_cli/default.nix' does not exist
error: path '/home/eymeric/code_bidouille/projet/nixpkgs/pkgs/by-name/se/serverpod_cli/default.nix' does not exist
update-source-version: error: Could not find attribute 'serverpod_cli'!
```
This PR is to be taken as a first-vibe fix but should probably never be merged.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568307
base-commit: 0942ff1a3261e100f1ac0caf9bc8fd632fb4a527
