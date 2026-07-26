From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacsPackages.org
Date: Sun, 26 Jul 2026 13:32:22 +0000
Message-ID: <545949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545949
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build --inputs-from . nixpkgs#emacsPackages.org`

nixpkgs is: https://releases.nixos.org/nixos/unstable/nixos-26.11pre1040357.e2587caef70c/nixexprs.tar.zst?lastModified=1784796856&rev=e2587caef70cea85dd97d7daab492899902dbf5d

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix build --inputs-from . nixpkgs#emacsPackages.org
org> structuredAttrs is enabled
org> trying https://elpa.gnu.org/packages/org-9.8.7.tar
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
org> trying https://elpa.gnu.org/packages/org-9.8.7.tar.lz
org>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
org>                                  Dload  Upload  Total   Spent   Left   Speed
org> 100  1.69M 100  1.69M   0      0  1.67M      0   00:01   00:01              0
error: hash mismatch in fixed-output derivation '/nix/store/zx3zmr03vz0hjllshmhdbyv9l47fkwp1-org-9.8.7.tar.drv':
           likely URL: (unknown)
            specified: sha256-bYBtYtZkvZYG1qhPWBTBcWoH0xW+NW4m4m5ime5w+vg=
                  got: sha256-2VI8ewlpqTahsOSNbtoc/nHCmiGLZ6e0VHS4Y2iTtN8=
        expected path: /nix/store/y3bxji0ldkh75bs6br79ny0nwg7mbjfn-org-9.8.7.tar
             got path: /nix/store/0s2c4wgq7gkn74k17v0vqad189qlpnly-org-9.8.7.tar
error: 1 dependencies of derivation '/nix/store/xi2w8vy6lpym86jhmkgarpqmrl0krpra-emacs-org-9.8.7.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11pre1036777.61b7c44c4073`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-devpre20260504-dev_6b2979e
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tomvd/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tomvd/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tomvd/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tomvd/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tomvd/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg4n6bgip1cyghpxs5jzb3fnh69m5n9r-lix-2.96.0-devpre20260504-dev_6b2979e/share`
 - nixpkgs: `/nix/store/qbddvhp9mjj2d9r2zn8bdqd9bpk2ml92-source`


### Notify maintainers

@jian-lin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545949
