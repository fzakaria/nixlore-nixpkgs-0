From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 19:09:42 +0000
Message-ID: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

after update to 4.8.10.0 cant connect via amneziawg protocol
on prev version all good https://github.com/NixOS/nixpkgs/commit/1ebf2de9af636a5752c15b4f40e504183f0b2ec8

### Steps to reproduce

1. install new version
2. run
3. try connect via amneziawg protocol

### Expected behaviour

connect to server

### Screenshots

https://github.com/user-attachments/assets/51203f3f-e142-433f-b615-088bb9a7e4c8

### Relevant log output
```console
$ AmneziaVPN
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://storage.googleapis.com/amnezia/amnezia.org"
IpcClient::init succeed
Started AmneziaVPN version 4.8.10.0
NixOS 25.11 (Xantusia) (x86_64)
SSL backend: OpenSSL 3.5.1 1 Jul 2025
VpnConfigurator::getDnsForConfig "172.29.172.254" "1.0.0.1"
"ConnectToVpn, Server index is 0, container is amnezia-awg, route mode is" Settings::VpnOnlyForwardSites
IpcClient::init succeed
[2025-09-18 19:03:35.722Z] [DEBUG] Amnezia LocalSocketController : Initializing
[2025-09-18 19:03:35.722Z] [DEBUG] Amnezia LocalSocketController : Connecting to: /var/run/amneziavpn/daemon.socket
[2025-09-18 19:03:35.722Z] [DEBUG] Amnezia LocalSocketController : Daemon connected
[2025-09-18 19:03:35.722Z] [DEBUG] Amnezia LocalSocketController : Check status
[2025-09-18 19:03:35.728Z] [DEBUG] Amnezia LocalSocketController : Reading
[2025-09-18 19:03:35.728Z] [DEBUG] Amnezia LocalSocketController : Parse command: status
[2025-09-18 19:03:41.720Z] [DEBUG] Amnezia LocalSocketController : Deactivating
VpnConfigurator::getDnsForConfig "172.29.172.254" "1.0.0.1"
"ConnectToVpn, Server index is 0, container is amnezia-awg, route mode is" Settings::VpnOnlyForwardSites
IpcClient::init succeed
[2025-09-18 19:03:44.260Z] [DEBUG] Amnezia LocalSocketController : Initializing
[2025-09-18 19:03:44.260Z] [DEBUG] Amnezia LocalSocketController : Connecting to: /var/run/amneziavpn/daemon.socket
[2025-09-18 19:03:44.260Z] [DEBUG] Amnezia LocalSocketController : Daemon connected
[2025-09-18 19:03:44.260Z] [DEBUG] Amnezia LocalSocketController : Check status
[2025-09-18 19:03:44.264Z] [DEBUG] Amnezia LocalSocketController : Reading
[2025-09-18 19:03:44.264Z] [DEBUG] Amnezia LocalSocketController : Parse command: status
[2025-09-18 19:03:44.270Z] [DEBUG] Amnezia LocalSocketController : Reading
[2025-09-18 19:03:44.270Z] [DEBUG] Amnezia LocalSocketController : Parse command: disconnected
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11pre862643.8d4ddb19d03c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/1gj9a2g5rrclcjbqqnh4lcanxab00byv-nixos/nixos`
 ```
### Notify maintainers

@sund3RRR

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444094
