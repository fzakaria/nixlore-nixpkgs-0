From: "AlohaHenrySCD" <AlohaHenrySCD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge-rev 2.5.2 : UI rendering is broken when launching the application directly
Date: Sun, 23 Aug 2026 08:00:15 +0000
Message-ID: <555668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555668
X-GitHub-Login: AlohaHenrySCD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After launching the application, the UI is rendered incorrectly and the layout appears broken.
The application's functionality itself seems to work normally, but I am unable to open the Settings page.

### Steps to reproduce

System: NixOS Asahi Linux
On NixOS with the niri compositor, launch Clash Verge Rev either:
- from fuzzel, or
- by running clash-verge from the command line.

### Expected behaviour

[screenshot in the readme](https://github.com/clash-verge-rev/clash-verge-rev)

### Screenshots

[screenshot](https://github.com/clash-verge-rev/clash-verge-rev/issues/7795)

https://github.com/user-attachments/assets/0b796ae3-1f0a-44b5-8124-9a7febea78e0

### Relevant log output
```console
[2026-08-22 16:31:49.453] INFO read_commands; n_commands=1
[2026-08-22 16:31:49.530] INFO [Window] 新窗口创建成功，等待前端渲染后显示
[2026-08-22 16:31:49.530] INFO [Window] 窗口创建成功
[2026-08-22 16:31:49.582] INFO [Lightweight] 轻量模式已关闭
[2026-08-22 16:31:49.614] ERROR [Window] 轻量模式退出失败，无法恢复应用窗口
[2026-08-22 16:36:49.798] INFO [Window] 检测到从单例模式恢复应用窗口
[2026-08-22 16:36:49.857] INFO [Window] 开始智能显示主窗口
[2026-08-22 16:36:49.858] INFO [Window] 开始激活窗口
[2026-08-22 16:36:49.858] INFO [Window] 窗口激活成功
[2026-08-22 16:38:23.766] INFO [Window] 检测到从单例模式恢复应用窗口
[2026-08-22 16:38:23.825] INFO [Window] 开始智能显示主窗口
[2026-08-22 16:38:23.825] INFO [Window] 开始激活窗口
[2026-08-22 16:38:23.825] INFO [Window] 窗口激活成功
[2026-08-22 16:41:25.596] INFO [Window] 检测到从单例模式恢复应用窗口
[2026-08-22 16:41:25.657] INFO [Window] 开始智能显示主窗口
[2026-08-22 16:41:25.658] INFO [Window] 开始激活窗口
[2026-08-22 16:41:25.658] INFO [Window] 窗口激活成功
[2026-08-22 16:49:40.327] INFO [Timer] Starting timer task: uid=*****
```
### Additional context

_No response_

### System metadata

> nix-info -m
 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@HHR2020

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555668
