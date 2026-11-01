From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 5.0.1 -> 5.1.1
Date: Sun, 01 Nov 2026 02:03:10 +0000
Message-ID: <576778.r5725968593@nixpkgs.nixlore.dev>
In-Reply-To: <576778@nixpkgs.nixlore.dev>
References: <576778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576778#pullrequestreview-5725968593
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Loading for me. Some issues with the Qt app right now, probably related to version of qtwebengine in the current nixpkgs channel update; happening for what's in unstable in addition to this update. Web interface loads fine and works as expected.
```
2026-10-31T20:55:58 coolercontrol INFO [default]: Loaded stored daemon access token.
2026-10-31T20:55:58 coolercontrol WARN [qt.qpa.services]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
2026-10-31T20:55:58 coolercontrol CRIT [js]: Not allowed to load local resource: qrc:///qtwebchannel/qwebchannel.js
2026-10-31T20:55:58 coolercontrol INFO [default]: Successfully loaded UI at:  "https://localhost:11987"
```
## :white_check_mark: `nixpkgs-review` result for [#576778](https://github.com/NixOS/nixpkgs/pull/576778)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 576778`
Commit: [`100b83c80269da7c9a479819b25a6e70cfe24f76`](https://github.com/NixOS/nixpkgs/commit/100b83c80269da7c9a479819b25a6e70cfe24f76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/100b83c80269da7c9a479819b25a6e70cfe24f76..pull/576778/head))
Merge: [`d257805d43e6bbee48e39b5b8ae92dd56b2e3285`](https://github.com/NixOS/nixpkgs/commit/d257805d43e6bbee48e39b5b8ae92dd56b2e3285)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/41260639226/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrol-ui-data
- coolercontrol.coolercontrold

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrol-ui-data
- coolercontrol.coolercontrold

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
