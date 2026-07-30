From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: graphical corruption on unstable
Date: Thu, 30 Jul 2026 22:05:30 +0000
Message-ID: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I originally saw the bug report https://github.com/NixOS/nixpkgs/pull/546288 on 26.05, but am seeing the same behavior happening in unstable. I saw mention of a commit previously fixing it on master, and backported to 26.05, but I'm still seeing issues on unstable despite that. Screenshots of examples of graphical corruption attached below.

Types of corruption include disappearing text, garbled fonts, graphical artifacting, and more examples in the screenshots. Closing and reopening windows makes the corruption only go away temporarily. Like in #546288, MOZ_ENABLE_WAYLAND=0 is a workaround but does not fix the underlying issue.

This does not happen for me in other programs, and has only started happening to me in Firefox since 153.

I'm not sure that this is a duplicate because #546288 only fixed it on stable, while I'm still seeing the issue on unstable.

### Steps to reproduce

1. nixos-unstable, 0954f7e
2. Plasma under wayland
3. Firefox 153.0.1
4. nvidia driver 610.43.03, nvidia-open (not sure if relevant, including for completeness)

### Expected behaviour

There should not be graphical corruption.

### Screenshots

A few examples of the graphical corruption
https://github.com/user-attachments/assets/4c97dc68-95ba-4726-9146-f02e42f064b0

https://github.com/user-attachments/assets/971f9f39-0ea6-456f-bed0-e0f43de63777

https://github.com/user-attachments/assets/36d7dbdc-d344-45ec-8e17-37106ee638e9

### Relevant log output
```console

```
### Additional context

https://matrix.to/#/!6oudZq5zJjAyrxL2uY:0upti.me/$WNbO2cvUHA-aGd4XlS1WToUt0Yk28V21gZZNs8a4o44?via=catgirl.cloud&via=matrix.org&via=nixos.dev

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260729.0954f7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/bzc7kf828kg6zlan92766rb2inciclc4-source`

### Notify maintainers

@booxter @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547568
