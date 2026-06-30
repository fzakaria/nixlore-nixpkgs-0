From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tailscale: 1.98.5 -> 1.98.8
Date: Tue, 30 Jun 2026 17:12:52 +0000
Message-ID: <537129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537129
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog:

### [Tailscale v1.98.8](https://tailscale.com/changelog#2026-06-29)
Note: 1.98.6 and 1.98.7 were [release candidates](https://tailscale.com/docs/reference/tailscale-client-versions#release-candidate-track) intended for testing only.

- An issue causing connectivity disruptions when the operating system wakes from sleep in [wireguard-go](https://github.com/tailscale/wireguard-go) is resolved.
- An issue causing excessive handshake initiation retries in [wireguard-go](https://github.com/tailscale/wireguard-go) is resolved.
- An issue causing connection leaks in [Tailscale SSH Session Recording](https://tailscale.com/docs/features/tailscale-ssh/tailscale-ssh-session-recording) is resolved.
- `ip:publicAddress` [device posture attribute](https://tailscale.com/docs/features/device-posture#device-posture-attributes) is available for use in [postures](https://tailscale.com/docs/features/device-posture#postures) and viewable on the Machines page of the admin console. To test, go to the Settings page of the admin console and toggle Public IP addresses for device posture [(beta)](https://tailscale.com/docs/reference/tailscale-release-stages#beta).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537129
base-commit: c31aedc11fd11ba385baf775c3e527948fa8f065
