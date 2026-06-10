From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elephant: services.elephant.enable = true; doesn't launch elephant
Date: Wed, 10 Jun 2026 14:12:52 +0000
Message-ID: <530379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530379
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

26.05

### Describe the bug

Adding   services.elephant.enable = true;
to configuration.nix doesn't launch elephant nor start the service.

### Steps to reproduce

add services.elephant.enable = true; to configuration.nix as described [here](https://search.nixos.org/options?channel=26.05&query=elephant#show=option%253Aservices.elephant.enable)

nixos-rebuild switch

### Expected behaviour

sudo systemctl status elephant.service should appear

### Screenshots

https://github.com/user-attachments/assets/cdf79072-6d8e-4c5f-99f4-0b71920dfef8

### Relevant log output

See above

### Additional context

Upgraded NixOS from 25.11 to 26.05

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.1550.bd0ff2d3eac2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/23fyz7dr2csrz3mwp1aymcf5m0m4vxbv-nixos-26.05/nixos`

### Notify maintainers

@adamcstephens
@saadndm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530379
