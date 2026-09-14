From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplipWithPlugin: `AttributeError: module 'urllib.request' has no attribute 'URLopener'`
Date: Mon, 14 Sep 2026 16:53:01 +0000
Message-ID: <563273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563273
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

At least `hp-setup` and `hp-devicesettings` fail with the following error:
```
ev@ev-nixos-desktop ~ $ hp-setup
/nix/store/fjzvlp2jzrs3b4hgp6w5ljy63kbl0rvl-hplip-3.26.4/share/hplip/prnt/cups.py:706: SyntaxWarning: 'return' in a 'finally' block
  return fax_ppd,expected_fax_ppd_name, nick
Traceback (most recent call last):
  File "/nix/store/fjzvlp2jzrs3b4hgp6w5ljy63kbl0rvl-hplip-3.26.4/share/hplip/setup.py", line 49, in <module>
    from base import device, utils, tui, models, module, services, os_utils
  File "/nix/store/fjzvlp2jzrs3b4hgp6w5ljy63kbl0rvl-hplip-3.26.4/share/hplip/base/device.py", line 2692, in <module>
    class LocalOpener(urllib_request.URLopener):
                      ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'urllib.request' has no attribute 'URLopener'
```
### Steps to reproduce

1. Launch  `hp-setup` or `hp-devicesettings` from a terminal.
2. Command fails with the aforementioned error.

### Expected behaviour

Both commands should run without errors.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260913.ef34387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source`

### Notify maintainers

None listed.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563273
