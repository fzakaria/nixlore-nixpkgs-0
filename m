From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-desktop: Fails to launch
Date: Wed, 04 Mar 2026 20:30:43 +0000
Message-ID: <496688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496688
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `proton-mail` command from the `protonmail-desktop` packages fails with `Missing proton-mail.desktop file`.

### Steps to reproduce

```
➜  ~ nix-shell -p protonmail-desktop 

[nix-shell:~]$ proton-mail 
21:28:12.623 (main)         › App start is mac: false is windows: false islinux: true version: 1.9.1 params [
  '/nix/store/wzvbll6v8b8g6nrk20gs70mxxywr93xi-electron-unwrapped-38.7.1/libexec/electron/electron',
  '/nix/store/ck9wx0ansih1wmkh9k328wgjlwhzd8dl-protonmail-desktop-1.9.1/share/proton-mail/app.asar'
]
21:28:12.628 (main)         › Build info: {"idaTag":"ida-359","buildTag":"ida-359","appVersion":"1.9.1"}
21:28:12.628 (main)         › Desktop features: inapppayments:true, themeselection:true, earlyaccess:true, multiaccount:true, latestversioncheck:true, installsource:true, mailtotelemetry:false, mailtoupdate:true, esuserchoice:true, fulltheme:true, storeversion:true, heartbeatmetrics:true, statstelemetry:true, restrictedthemeselection:true, clearappmodal:true
21:28:16.107 (protocol)     › Checking default mailto
21:28:16.109 (protocol)     › Missing proton-mail.desktop file
Segmentation fault         (core dumped) proton-mail
```

### Expected behaviour

No failure.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.1335.09eb77e94fa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-24.11-24.11, unstable"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`
```

### Notify maintainers

@rsniezek @SebTM @matteo-pacini 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496688
