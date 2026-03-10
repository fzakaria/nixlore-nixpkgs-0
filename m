From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: broken UI
Date: Tue, 10 Mar 2026 18:55:41 +0000
Message-ID: <498610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498610
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The client does not have 'connect' button and servers list

### Steps to reproduce

Run amnezia-vpn

### Expected behaviour

Button "connect" and server list in the main menu

### Screenshots

https://github.com/user-attachments/assets/1d3b5652-cfdc-4aa9-92dd-e34f1f4490c7

### Relevant log output
```console
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://amnezia.org"
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: push: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
[2026-03-10 18:40:12.353Z] [WARNING] Amnezia  : QDBusTrayIcon encountered a D-Bus error: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.StatusNotifierWatcher was not provided by any .service files")
[2026-03-10 18:40:12.448Z] [DEBUG] Amnezia  : failed to decrypt the data
[2026-03-10 18:40:12.492Z] [DEBUG] Amnezia  : Logger::setServiceLogsEnabled(): Logs transitioned to be  enabled
[2026-03-10 18:40:12.492Z] [INFO] Amnezia  : Started AmneziaVPN version 4.8.14.1
[2026-03-10 18:40:12.492Z] [INFO] Amnezia  : NixOS 26.05 (Yarara) (x86_64)
[2026-03-10 18:40:12.492Z] [INFO] Amnezia  : SSL backend: OpenSSL 3.6.1 27 Jan 2026
[2026-03-10 18:40:12.694Z] [DEBUG] Amnezia  : 403
[2026-03-10 18:40:12.694Z] [DEBUG] Amnezia  : go to the next storage endpoint
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : 404
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : go to the next storage endpoint
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : ""
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : QNetworkReply::InternalServerError
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : "empty proxy url"
[2026-03-10 18:40:12.862Z] [DEBUG] Amnezia  : 0
```
### Additional context

I use Hyprland and RTX 3060. Driver version: 590.48.01

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`

### Notify maintainers

@sund3RRR

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498610
