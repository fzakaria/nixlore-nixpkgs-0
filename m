From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/autobrr: no secret handling for OIDC client secret
Date: Sun, 06 Dec 2026 01:46:46 +0000
Message-ID: <598168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598168
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

There is no easy way to provide the OIDC client secret to autobrr in a file outside of the nix store. I think there should be, similar to the removed session secret.

### Steps to reproduce

1. Attempt to follow autobrr docs to setup OIDC
2. Realize this will put the client secret in the nix store

### Expected behaviour

1. Attempt to follow autobrr docs to setup OIDC
2. Provide the secret in `services.autobrr.oidcClientSecretFile` or similar.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://autobrr.com/configuration/authentication#enable-oidc-in-autobrr

I modified the module locally to replace the session secret with oidc client secret and it works fine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.05 (Yarara), 26.05.15439.9aa1957a9779`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/wsnjsr1p59g1l60knz07lxiqn0mrxks7-nixos-26.05/nixos`

### Notify maintainers

@av-gal 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598168
