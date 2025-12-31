From: "sdaugherty" <sdaugherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: crashes associated with libgallium-25.2.6.so and nvidia cards
Date: Wed, 31 Dec 2025 17:03:51 +0000
Message-ID: <475673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475673
X-GitHub-Login: sdaugherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I've been seeing occasional crashes in Firefox that appears to be happening in libgallium-25.2.6.so

https://crash-stats.mozilla.org/report/index/a307d3a7-e1c8-40fd-947a-57e160251231

looking for similar reports in Mozilla's crash reporter, the vast majority of them with similar stack signatures are from other NixOS 25.11 users with Nvidia cards as well. 

https://crash-stats.mozilla.org/signature/?product=Firefox&signature=libgallium-25.2.6.so&date=%3E%3D2025-12-24T16%3A47%3A00.000Z&date=%3C2025-12-31T16%3A47%3A00.000Z&_columns=date&_columns=product&_columns=version&_columns=build_id&_columns=platform&_columns=reason&_columns=address&_columns=install_time&_columns=startup_crash&_sort=-date&page=1

### Steps to reproduce

Not sure. Issue is occurring seemingly at random, anywhere from twice a day to once every 2 days.

### Expected behaviour

firefox was not expected to crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[root@mystra:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2793.89dbf01df72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/sac0rlr0ca9774bik89x3scbf7xrvqyd-nixos-25.11/nixos`


### Notify maintainers


    @booxter @mweinelt


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475673
