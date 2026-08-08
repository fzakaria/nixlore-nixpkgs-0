From: "SomeAspy" <SomeAspy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomachine-client: hash mismatch
Date: Sat, 08 Aug 2026 17:11:36 +0000
Message-ID: <550535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550535
X-GitHub-Login: SomeAspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Fails to install with hash mismatch

### Steps to reproduce

Possible duplicate of #513209, but I'm opening a new issue because this is a separate version change
NoMachine stable is now `10.0.57_2`
current URL resolved by the package points to `https://download.nomachine.com/download/9.5/Linux/nomachine_9.5.7_2_x86_64.tar.gz` which is now a redirect to the nomachine home page

### Expected behaviour

nomachine-client should install

### Screenshots

_No response_

### Relevant log output

```console
nomachine_9.5.7_2_x86_64.tar.gz> 100 161.0k   0 161.0k   0      0  51574      0           00:03          80187
error: hash mismatch in fixed-output derivation '/nix/store/sbw5ymc1frxmqgq2qs72q7qqyyisyq5x-nomachine_9.5.7_2_x86_64.tar.gz.drv':
         specified: sha256-8f4ZL3Ko5VunojXLvTS9P3oB+ZVCSYIA0GIjM8VpUO4=
            got:    sha256-L/UDjPmPmMli3K1ow9q52XZ6pwzWH2y2ig0SwSuneeo=
error: Cannot build '/nix/store/awing93cv3v3c67dlym4c8hif94psvs6-nomachine-client-9.5.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/65cfz3r62q09vi0xc3a5abq78ccc3nlk-nomachine-client-9.5.7
error: Cannot build '/nix/store/pxmzrahl48mxd29x8bdavlhy0nv6c9c5-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gak6z6c9ymy8c1l0g55h04fqwbmvqq2s-home-manager-path
error: Cannot build '/nix/store/2fz5f33rc1j35k683x6ppiqhwp3ygxgc-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1jyqip2ii6rpi8snyvasdzg14nik6cvw-man-paths
error: Cannot build '/nix/store/zqw0nxlrp62z84k6b8qpb83qf8cvzqnp-nomachine-client-9.5.7-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zi33sjvl10dwhjrarr67jwhx2g0bji36-nomachine-client-9.5.7-fish-completions
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260726.624af66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@talyz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550535
