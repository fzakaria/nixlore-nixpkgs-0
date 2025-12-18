From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: 'server_host' option is deprecated
Date: Thu, 18 Dec 2025 09:37:02 +0000
Message-ID: <471940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471940
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

just a deprecation warning for now

https://github.com/NixOS/nixpkgs/blob/1306659b587dc277866c7b69eb97e5f07864d8c4/nixos/modules/services/home-automation/home-assistant.nix#L408
```
Dec 18 09:22:47 isere hass[31088]: 2025-12-18 09:22:47.604 WARNING (MainThread) [homeassistant.helpers.config_validation] The 'server_host' option near /var/lib/hass/configuration.yaml:4 is deprecated, please remove it from your configuration
```
### Steps to reproduce
```nix
{ services.home-assistant.enable = true; }
```
should be enough to trigger the warning as the default is set to 0.0.0.0 and ::

https://github.com/NixOS/nixpkgs/blob/1306659b587dc277866c7b69eb97e5f07864d8c4/nixos/modules/services/home-automation/home-assistant.nix#L410

### Expected behaviour

No deprecating warning

### Screenshots

https://github.com/user-attachments/assets/068aba0d-724f-4182-85de-113d095a4b2e

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34, NixOS, 26.05 (Yarara), 26.05.20251217.af84f9d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/krhf9igjyi7h8c5mlddxd8fhwv1ljmzm-source`

### Notify maintainers

@dotlambda @fabaff @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471940
