From: "colin-small" <colin-small@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orca-slicer: App does not display correctly on KDE Plasma and Wayland and is unusable.
Date: Mon, 06 Jul 2026 23:39:27 +0000
Message-ID: <539102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539102
X-GitHub-Login: colin-small
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When launching the application it doesn't display the UI correctly and is unusable. I am using KDE Plasma and Wayland on unstable.

### Steps to reproduce

Launch orca-slicer in any way: Plasma app menu, terminal etc..

### Expected behaviour

I expect the application to launch and look normal and be usable.

### Screenshots

https://github.com/user-attachments/assets/29290385-07b6-420b-ac49-1fd70434a3b4

[PID-10119-orcaslicer_main.txt](https://github.com/user-attachments/files/29723911/PID-10119-orcaslicer_main.txt)
[PID-10649 -orcaslicer_main.txt](https://github.com/user-attachments/files/29723909/PID-10649.-orcaslicer_main.txt)

### Relevant log output
```console
attached crash logs, additional context below from terminal
```
### Additional context

Additional info from the terminal.
```
(orca-slicer:10119): Pango-CRITICAL **: 19:16:57.747: pango_font_description_set_size: assertion 'size >= 0' failed

(orca-slicer:10119): GLib-GIO-ERROR **: 19:16:58.053: No GSettings schemas are installed on the system
Aborted                    (core dumped) orca-slicer
```
I noticed that if I launch it with GTK_USE_PORTAL=1 it seems to launch normally and be usable.

https://github.com/user-attachments/assets/d2bca1dc-9974-4e70-8ff1-ffac30e79ccc

But when closing the app windows it still crashes.

On the terminal after closing the app windows it also displays:
```
(orca-slicer:10649): GLib-GIO-ERROR **: 19:24:40.287: No GSettings schemas are installed on the system
Aborted                    (core dumped) GTK_USE_PORTAL=1 orca-slicer
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre1027867.d407951447dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jg1nlgf7cmvhb6y5ib7k5n0z663vqi50-nixos/nixos`

### Notify maintainers

@zhaofengli @ovlach @pinpox @liberodark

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539102
