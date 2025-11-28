From: "Haennetz" <Haennetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changedetection-io: Exception: No module named 'playwright'
Date: Fri, 28 Nov 2025 21:17:37 +0000
Message-ID: <466066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466066
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hey there first thanks for maintaining that package.
I noticed that when I enabled playwirghtSupport and launch a check it reports the error `Exception: No module named 'playwright'`

### Steps to reproduce

1. Use this config
```nix
  services.changedetection-io = {
    enable = true;
    listenAddress = "0.0.0.0";
    playwrightSupport = true;
  };
```
2. Add a new webpage
3. Set the `Fetch Method` to `Playwright Chromium/Javascript`
4. Save it.

### Expected behaviour

have the module incuded in the package

### Screenshots

https://github.com/user-attachments/assets/74018e9f-876e-4d00-92c3-0393e6d393cc

### Relevant log output
```console
Nov 28 22:09:27 nixcd changedetection.py[20924]: 2025-11-28 22:09:27.364 | ERROR    | changedetectionio.async_update_worker:async_update_worker:292 - Worker 8 exception processing watch UUID: 2b73db3c-6c21-40c6-80d7-ecc3a20b3c32
Nov 28 22:09:27 nixcd changedetection.py[20924]: 2025-11-28 22:09:27.365 | ERROR    | changedetectionio.async_update_worker:async_update_worker:293 - No module named 'playwright'
Nov 28 22:09:27 nixcd changedetection.py[20924]: 2025-11-28 22:09:27.365 | DEBUG    | changedetectionio.async_update_worker:async_update_worker:386 - Cleared fetcher content for UUID 2b73db3c-6c21-40c6-80d7-ecc3a20b3c32
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11pre891611.b6a8526db03f"`
 - nixpkgs: `/nix/store/s8ri7030farqh7zq0w74if1ingy6fq1i-source

### Notify maintainers

@MikaelFangel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466066
