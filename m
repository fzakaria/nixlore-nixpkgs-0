From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron-35.7.1
Date: Wed, 16 Jul 2025 15:24:19 +0000
Message-ID: <425816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425816
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

updated to latest nixpkgs-unstable 
build those packages

### Can Hydra reproduce this build failure?

I don't know how to see Hydra

### Link to Hydra build job

I don't know how to see Hydra

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/f6hr3mig2cs5z3f47rcll6vvwhqwxg7w-electron-v35.7.1-darwin-arm64.zip.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://github.com/electron/electron/releases/download/v35.7.1/electron-v35.7.1-darwin-arm64.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download electron-v35.7.1-darwin-arm64.zip from any mirror
       For full logs, run:
         nix log /nix/store/f6hr3mig2cs5z3f47rcll6vvwhqwxg7w-electron-v35.7.1-darwin-arm64.zip.drv
error: 1 dependencies of derivation '/nix/store/bc5f5dwc28i3z7jxha177zcr4q9x5jhp-electron-35.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jg9q5sicl4nlw52pxk2ph300q932qk66-youtube-music-3.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3f9chkm80z58irirh9l3cax0i13xb0ym-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j7ifpzwqgvwa0cx9fn8w5yzf0n5055p9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/78zf3knhph7h17pdf4rn9y78qvnp185z-darwin-system-25.11.e04a388.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/9g7vwfbsk7hcp12vrm8a82cnv6y9v8fb-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/425816
