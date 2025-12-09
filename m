From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Cannot sign in from matrix
Date: Tue, 09 Dec 2025 06:48:38 +0000
Message-ID: <469205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469205
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The issue is element has the wrong address to link back to the app therefore not allowing you to login into the app.

### Steps to reproduce

1. nix-shell
2. on login page click sign in and sign in from matrix.com.
3. The issue arises.

### Expected behaviour

To login and use the app.

### Screenshots

_No response_

### Relevant log output

```console
/Users/eveeifyeve/Library/Application Support/Element exists: yes
/Users/eveeifyeve/Library/Application Support/Riot exists: no
Reached Electron ready state
Loading app config: /nix/store/zz9y0nq7dwwxxidl771arssh57n1bacl-element-desktop-1.12.3/share/element/webapp/config.json
Loading local config: /Users/eveeifyeve/Library/Application Support/Element/config.json
Skipping nonexistent file: /Users/eveeifyeve/Library/Application Support/Element/config.json
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
Resetting the UI components after locale change
Opening main window
Ensuring storage is ready
Using storage mode 'encrypted' with backend 'system'
(node:61515) [DEP0044] DeprecationWarning: The `util.isArray` API is deprecated. Please use `Array.isArray()` instead.
(Use `Electron --trace-deprecation ...` to show where the warning was created)
Reading setting value for: Electron.warnBeforeExit = true
Reading setting value for: Electron.enableHardwareAcceleration = true
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
Reading setting value for: Electron.autoLaunch = disabled
```

### Additional context

I told the element team and they told me to report it here.
https://matrix.to/#/!xUW4PpAe1CmThA3r2wI8IrgwwsK006-zqWdJCljpd10/$1yVOdX2wwQ3eAdxH8_tkUaDTBZkgBCUZfa2n9r85E6Q?via=t2l.io&via=matrix.org&via=element.io

I added it as normal to my home-manager packages `pkgs.element-desktop`.
Browsers tested: firefox, chrome & safari (notified me of the issue with the not-correct url)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Ma27 @mguentner @D4ndellion @NickCao @teutat3s 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469205
