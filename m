From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vboot-utils
Date: Mon, 19 Oct 2026 06:01:40 +0000
Message-ID: <575854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575854
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`passthru.flashromChromeos` broken by #575585, non-existent doc output

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
┏━ 7 Errors: 
┃ error: Cannot build '/nix/store/f46gxl3vrwvz3myqqm75rbkfyxa105kw-nixos-system-9l-drobit-26.11.20261019.0d927ee.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/bf9lfmy92v1qagw7r91jixv8jgsfkflb-nixos-system-9l-drobit-26.11.20261019.0d927ee
┃ error: Cannot build '/nix/store/knrk56q0nfc3jz6wi2yv5j4lhwi6kvv7-etc.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/dna4yii34k520k379a3vpd8f11kl35pk-etc
┃ error: Cannot build '/nix/store/jn1pl19809i66zy3qp05bdxxf9f7hmj9-user-environment.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/dha50kj2djw016hkqh7lxxhpaljd1ldz-user-environment
┃ error: Cannot build '/nix/store/86c4lwvn6p0w3f4pwvmbzb6gcffx1y1l-home-manager-generation.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/j07rjb8p2cq0zcaqmpn3v4l5fnx4zj3r-home-manager-generation
┃ error: Cannot build '/nix/store/wpqncj4avpdc7yxnjhhgswlvgv2nr55y-home-manager-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/72q8ih3wzipi5k4l62g8ldw4vdmzciap-home-manager-path
┃ error: Cannot build '/nix/store/qvdiqai8nhhkf0167vasvidp22ykpl72-vboot-utils-143.16463.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/3zlhxcigqgc57jd210w7gla28ili1fi3-vboot-utils-143.16463
┃ error: builder for '/nix/store/jb7fdpr26npfyvrhhsr5m3dcapb3k1xc-flashrom-1.8.0.drv' failed to produce output path for output 'doc' at "/nix/store/jb7fdpr26npfyvrhhsr5m3dcapb3k1xc-flashrom-1.8.0.drv.chroot/root/n…
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-zen1, NixOS, 26.11 (Zokor), 26.11.20261018.713b207`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/vbvswnsrlwl4qljsxrz67l7cfra8nwpc-source`

### Notify maintainers

@jmbaur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575854
