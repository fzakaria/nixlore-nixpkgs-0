From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 14:50:04 +0000
Message-ID: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

there is an institutional config for eduroam that triggers `4-Way handshake failed`/`eapFail` when using iwd / networkmanager. this issue does not seem to occur using wpa_supplicant.

example;
```
Nov 04 14:16:07 probook kernel: wlan0: authenticate with f0:d0:18:4a:6d:d1 (local address=2a:62:b2:24:27:48)
Nov 04 14:16:07 probook kernel: wlan0: send auth to f0:d0:18:4a:6d:d1 (try 1/3)
Nov 04 14:16:07 probook kernel: wlan0: authenticated
Nov 04 14:16:07 probook kernel: wlan0: associate with f0:d0:18:4a:6d:d1 (try 1/3)
Nov 04 14:16:07 probook kernel: wlan0: RX AssocResp from f0:d0:18:4a:6d:d1 (capab=0x1011 status=0 aid=33)
Nov 04 14:16:07 probook kernel: wlan0: associated
Nov 04 14:16:07 probook kernel: wlan0: Limiting TX power to 23 (23 - 0) dBm as advertised by f0:d0:18:4a:6d:d1
Nov 04 14:16:08 probook iwd[1078]: TLS: Tunnel has disconnected with alert: bad_certificate
Nov 04 14:16:09 probook iwd[1078]: EAP completed with eapFail
Nov 04 14:16:09 probook iwd[1078]: 4-Way handshake failed for ifindex: 3, reason: 23
Nov 04 14:16:09 probook kernel: wlan0: deauthenticating from f0:d0:18:4a:6d:d1 by local choice (Reason: 23=IEEE8021X_FAILED)
Nov 04 14:16:09 probook iwd[1078]: event: connect-failed, reason: 23
Nov 04 14:16:09 probook iwd[1078]: event: state, old: connecting, new: disconnected
Nov 04 14:16:09 probook iwd[1078]: event: state, old: disconnected, new: autoconnect_quick
Nov 04 14:16:09 probook NetworkManager[789]: <error> [1793801769.1851] device (wlan0): Activation: (wifi) Network.Connect failed: GDBus.Error:net.connman.iwd.Failed: Operation failed
Nov 04 14:16:09 probook NetworkManager[789]: <warn>  [1793801769.1858] device (wlan0): Activation: failed for connection 'eduroam'
```
### Proposed solution
```markdown
tracking issue until resolved in thread

will update wiki.nixos.org with resolution when found
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583203
