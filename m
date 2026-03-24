From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode
Date: Tue, 24 Mar 2026 00:08:45 +0000
Message-ID: <502870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502870
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

install vscode

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/3q5047ndcl7lrrxzr2jz43skrdhvsvmj-VSCode_1.111.0_linux-x64.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/72n9fymzvkfnjv1pjpkr2vrag3ccxb8p-VSCode_1.111.0_linux-x64.tar.gz
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://update.code.visualstudio.com/1.111.0/linux-x64/stable
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       > 100    163 100    163   0      0   2769      0                              0
       >   0      0   0      0   0      0      0      0           00:03              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
       > 100    163 100    163   0      0   7552      0                              0
       >   0      0   0      0   0      0      0      0           00:02              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       > 100    163 100    163   0      0   7261      0                              0
       >   0      0   0      0   0      0      0      0           00:02              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
       > 100    163 100    163   0      0   8159      0                              0
       >   0      0   0      0   0      0      0      0           00:02              0
       > curl: (22) The requested URL returned error: 503
       > error: cannot download VSCode_1.111.0_linux-x64.tar.gz from any mirror
       For full logs, run:
         nix log /nix/store/3q5047ndcl7lrrxzr2jz43skrdhvsvmj-VSCode_1.111.0_linux-x64.tar.gz.drv
```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502870
