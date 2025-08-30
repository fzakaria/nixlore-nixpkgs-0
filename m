From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whatsapp-for-mac
Date: Sat, 30 Aug 2025 22:53:37 +0000
Message-ID: <438745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438745
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I just tried to build `whatsapp-for-mac` on `aarch64-darwin` on a macbook m2 pro using nix-darwin.

### Can Hydra reproduce this build failure?

I'm unable to check if hydra successfully built it since the search functionality gives me a 500.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/4hfy1wy6lj2ab03qgk1xvc6iwrjp2846-WhatsApp.app.drv' failed with exit code 1;
       last 16 log lines:
       >
       > trying https://web.whatsapp.com/desktop/mac_native/release/?version=2.25.16.81&extension=zip&configuration=Release&branch=relbranch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > error: cannot download WhatsApp.app from any mirror
       For full logs, run:
         nix-store -l /nix/store/4hfy1wy6lj2ab03qgk1xvc6iwrjp2846-WhatsApp.app.drv
error: 1 dependencies of derivation '/nix/store/qhck2dlvlgdv0aj91jwcyzm1i2dljivg-whatsapp-for-mac-2.25.16.81.drv' failed to build
error: 1 dependencies of derivation '/nix/store/flia8cdkcrjsqy5bd721yccz93xifdbf-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4gd21pq8akvcmyy5z60k79ivbz8sw4k1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4370hkfldjfrrbiwy4xw6i19l1m3sgfn-darwin-system-25.11.8df64f8.drv' failed to build
```
### Additional context

When I go to checkout the download URL, I see this:

https://github.com/user-attachments/assets/95686d45-43e2-4c53-a1d2-8e6ce9bc07a9

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`

### Notify maintainers

@iivusly

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438745
