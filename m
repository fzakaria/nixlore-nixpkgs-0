From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtrack: 2026.2.17765 -> 2026.2.19656
Date: Sun, 25 Oct 2026 00:18:43 +0000
Message-ID: <578573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578573
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates YouTrack to the latest stable release, `2026.2.19656`, which contains the fixes for the CVEs tracked in:

- #569361 — youtrack: security issues < 2026.2.19422
- #568911 — youtrack: security issues < 2026.2.19197
- #561157 — youtrack: security issues < 2026.2.18788

Addresses #569361, #568911 and #561157.

References:

- Upstream release feed (reports `2026.2.19656` as the current `Release` build): https://www.jetbrains.com/youtrack/update.xml
- JetBrains security fixes: https://www.jetbrains.com/privacy-security/issues-fixed/

The tracker also lists `youtrack@nixos-26.05` as affected. `release-26.05` currently carries the same `2026.2.17765` as `master`, so a backport of this exact bump to `2026.2.19656` will follow once this lands.

Note: the package's `update.sh` only refreshes `version`/`hash`, so `imageDigest` was updated manually with `skopeo`/`nix-prefetch-docker` for the `2026.2.19656` tag.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free). The version bump, digest/hash update, build and runtime check were produced with this agent and reviewed by @shahzadp.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
    - `youtrack run` starts the server, `http://127.0.0.1:8080/` returns HTTP 200, and the log reports `JetBrains YouTrack 2026.2`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578573
base-commit: c76c4c6d3b3d8a2cb3f218fa63b800b02d24bc6a
