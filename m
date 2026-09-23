From: "helsinki-Jo" <helsinki-Jo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexoptix-app: 5.57.0-latest -> 5.68.0-latest
Date: Wed, 23 Sep 2026 12:34:15 +0000
Message-ID: <566178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566178
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update flexoptix-app to 5.68.0-latest including these changes:

Version 5.68.0 (release date 16.09.2026)

    Fixed an issue where the app stopped detecting transceivers after a measurement error in the Optical Power Meter or OTDR (older Flexbox models only)
    Added a detail page for Flexbox 5 showing the serial number, firmware and bootloader versions, hardware revision, and network addresses

Version 5.67.0 (release date 19.08.2026)

    improved BLE connection speed
    stabilized state of laser toggle button in Optical Power Meter
    fixed a situation where Flexbox kept running data measurement when switching from Optical Power Meter or OTDR to the Serial Number Lookup feature
    added information after pairing a Flexbox 5 that was already paired with the same company
    the icon of the connected Flexbox now distinguishes between Flexbox 5 and older Flexbox models
    OTDR measurements are now reset after unplugging the transceiver
    improved wording in user management settings

Version 5.66.0 (release date 22.07.2026)

    improved OTDR error handling to keep the last successful measurement visible when an error occurs
    improved error messages in Serial Number Lookup for unsupported products
     added support for displaying all supported Rx wavelengths in the transceiver information panel on Flexbox 5
    fixed an issue where some app updates were not installed correctly

Version 5.65.1 (release date 24.06.2026)

    transceiver Lookup has been renamed to Serial Number Lookup, providing more consistent product information and support for additional FLEXOPTIX products
    improved detection of lost internet connections and app recovery when connectivity is restored
    improved OPM behavior by preventing the laser from being enabled until the connected transceiver has been successfully detected
    fixed an issue where the Connect button did not become available again after a failed connection attempt

Version 5.64.0 (release date 27.05.2026)

    fixed macOS keyboard shortcuts for Cmd + A and Cmd + X
    fixed unauthorized transceiver serial number searches incorrectly returning users to the start page
    improved app recovery after temporary network connection loss

Version 5.63.0 (release date 29.04.2026)

    error messages now include error codes for better Identification
    added Transceiver Info View for looking up transceiver information by serial number
    improved Linux error message with steps to recover from authentication setup failures
    fixed an issue on Linux where authentication could fail at startup
    fixed an issue where the app could fail to connect when IPv6 was unavailable instead of falling back to IPv4

Version 5.61.0 (release date 01.04.2026)

    fixed an issue where login could fail and prevent the Flexbox list from being displayed
    improved browser guidance on Linux when redirecting back to the app after login
    fixed an issue where canceling login could cause the app to remain stuck in “Updating”
    fixed an issue where failed Flexbox 5 patches could trigger an incorrect service error

Version 5.60.0 (release date 18.03.2026)

    added feature for enabling or disabling auto-tuning on supported transceivers for Flexbox 5
    changed underlying login flow to reduce required firewall, web proxy and security settings
    increased displayed decimals for frequencies of 25GHz or 75GHz grid tunable transceivers
    improved internet availability detection to reduce amount of failing requests
    fixed restarting after downloading an update
    fixed display issue with outdated data when starting OPM

Version 5.59.0 (release date 05.02.2026)

    updated Privacy Policy

Version 5.58.0 (release date 21.01.2026)

    fixed an issue where the app was unresponsive after coming back from standby/sleep
    improved WLAN stability when changing or reconnecting to a network
    fixed an issue where the app could become unresponsive after a WLAN settings error

implements https://github.com/NixOS/nixpkgs/issues/565977

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566178
base-commit: bca6358cc2efe4a9524d514926057539533e1c52
