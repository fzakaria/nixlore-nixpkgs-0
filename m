From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Sun, 19 Jul 2026 16:56:25 +0000
Message-ID: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Mopidy and its extension set to Core 4. Extensions without compatible upstream releases (`mopidy-tidal` and `mopidy-ytmusic`) are marked broken instead of carrying unmerged downstream ports.

Mopidy changelog: https://github.com/mopidy/mopidy/blob/v4.0.5/docs/changelog/index.md#v405-2026-10-16

Additional extension updates included:
- Mopidy-Local 4.0.1: https://github.com/mopidy/mopidy-local/releases/tag/v4.0.1
- Mopidy-MPD 4.0.1: https://github.com/mopidy/mopidy-mpd/releases/tag/v4.0.1
- Mopidy-ListenBrainz 0.4.2: https://redirect.github.com/suaviloquence/mopidy-listenbrainz/tree/v0.4.2
- Mopidy-Scrobbler 3.1.1: https://redirect.github.com/mopidy/mopidy-scrobbler/releases/tag/v3.1.1
- Mopidy-Spotify 5.0.1: https://redirect.github.com/mopidy/mopidy-spotify/releases/tag/v5.0.1
- Mopidy-TuneIn 2.0.0: https://redirect.github.com/mopidy/mopidy-tunein/releases/tag/v2.0.0

Closes #528800
Closes #528790
Supersedes #537133

Includes the Mopidy 4.0.5 security fix for file-library `lookup()` bypassing `file/media_dirs` through the unauthenticated HTTP JSON-RPC API ([upstream report](https://redirect.github.com/mopidy/mopidy/issues/2350)).

A separate, backward-compatible security fix is needed for Mopidy 3.4.2 on `release-26.05`.

Assisted-by: pi coding agent / Mika (OpenAI gpt-6.1-sol)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543550
base-commit: 7d2e6e98eeead09f01649627a5643d5f2f717e57
