From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphone: Call Recording Doesn't Work
Date: Thu, 04 Jun 2026 16:05:59 +0000
Message-ID: <528017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528017
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Call recording doesn't work. 

### Steps to reproduce

1. In settings enable "Enable automatic call recording"
2. Make or receive a call.
3. `~/Documents/linphone/captures` is created but there are no recordings inside.

### Expected behaviour

The call is recorded.

### Screenshots

_No response_

### Relevant log output

```console
Nothing seems relevant.


2026-06-04 12:01:24:282 [app] DEBUG [Main] Setting ShareOpenGLContexts
 2026-06-04 12:01:24:282 [app] DEBUG [Main] Disabling VSync
 2026-06-04 12:01:24:282 [app] DEBUG [Main] Disabling QML disk cache
 2026-06-04 12:01:24:282 [app] DEBUG [Main] Setting application to UTF8
 2026-06-04 12:01:24:282 [app] DEBUG [Main] Creating application
 2026-06-04 12:01:24:338 [app] DEBUG app thread is QThread(0x592f5f28e430, name = "Qt mainThread")
 2026-06-04 12:01:24:338 [app] DEBUG Starting app with Qt version 6.11.0
 2026-06-04 12:01:24:338 [app] WARNING [Main] The application doesn't support the CrashReporter.
 2026-06-04 12:01:24:339 [app] MESSAGE Loading Fonts
 2026-06-04 12:01:24:350 [app] MESSAGE Font families loaded:
         Noto Sans
        Noto Sans Light
        Noto Sans ExtraBold
        Noto Sans ExtraLight
        Noto Sans Black
        Noto Sans Thin
        Noto Sans Medium
        Noto Sans SemiBold
        An Emoji Family
        OpenMoji Color
        OpenMoji
 2026-06-04 12:01:24:350 [app] MESSAGE [App]: Starting Thread
 2026-06-04 12:01:24:350 [app] MESSAGE Thread is running
 2026-06-04 12:01:24:468 [app] DEBUG installed sys locale "en_CA"
 2026-06-04 12:01:24:468 [app] MESSAGE [App]: Display server : wayland
 2026-06-04 12:01:24:468 [app] MESSAGE Starting application Linphone (bin: linphone). Version:6.1.0 Os:nixos/26.11 Qt:6.11.0
 2026-06-04 12:01:24:468 [app] MESSAGE "Updating `/home/kevincox/.local/share/applications/linphone.desktop`…"
 2026-06-04 12:01:24:468 [app] MESSAGE "Updating `/home/kevincox/.local/share/applications/linphone.desktop`…"
 2026-06-04 12:01:24:468 [app] DEBUG binpath= "/nix/store/6sm8k4q366in6wigb2yjgpag3bnvcrs4-linphone-desktop-6.1.0/bin/..linphone-wrapped-wrapped"
 2026-06-04 12:01:24:468 [app] DEBUG exec path autostart set classic package= "/nix/store/6sm8k4q366in6wigb2yjgpag3bnvcrs4-linphone-desktop-6.1.0/bin/..linphone-wrapped-wrapped"
 2026-06-04 12:01:24:468 [app] MESSAGE Icon already exists in  "/home/kevincox/.local/share/icons/hicolor/scalable/apps/" . It is not replaced.
 2026-06-04 12:01:24:468 [app] DEBUG [Main] Initializing core for primary application
```

### Additional context

This happened in the past as well but seems to have recurred after the major update: https://github.com/NixOS/nixpkgs/issues/219551

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11pre1008282.331800de5053`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/db1a5l7i18a49g12cjj1scv91mdz7wqv-nixos/nixos`

### Notify maintainers

@Naxdy @jluttine 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528017
