From: "Gleydar" <Gleydar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs.pkgs.org
Date: Tue, 01 Sep 2026 12:48:29 +0000
Message-ID: <558784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558784
X-GitHub-Login: Gleydar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/26.05#emacs.pkgs.org -L`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build github:NixOS/nixpkgs/26.05#emacs.pkgs.org -L

org> structuredAttrs is enabled
org>
org> trying https://elpa.gnu.org/packages/org-9.8.3.tar
org>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
org>                                  Dload  Upload  Total   Spent   Left   Speed
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org>
org> trying https://elpa.gnu.org/packages/org-9.8.3.tar.lz
org>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
org>                                  Dload  Upload  Total   Spent   Left   Speed
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
org>   0      0   0      0   0      0      0      0                              0
org> curl: (22) The requested URL returned error: 404
org> error: cannot download org-9.8.3.tar from any mirror
```

### Additional context

Apparently, org version 9.8.3 was pulled from elpa, subsequent versions are available again.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260820.5880666`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/yksqyaznir5maq7m4npq20ajrkf76jkb-source`

### Notify maintainers

No maintainers found

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558784
