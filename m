From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_grayjay_5_=E2=86=92_9?=
Date: Thu, 02 Oct 2025 23:09:53 +0000
Message-ID: <448090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448090
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

grayjay

### Version in unstable

9

### Version in stable

5

### Reasoning for backport

Building version 5 from stable gets stuck at this
```
Submodule path 'Grayjay.Engine': checked out '5cacf3e3023204018f05ca5811c7224a4d913e13'
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Enumerating objects: 144, done.
remote: Counting objects: 100% (144/144), done.
remote: Compressing objects: 100% (73/73), done.
remote: Total 95 (delta 15), reused 1 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (95/95), 10.26 KiB | 656.00 KiB/s, done.
From https://gitlab.futo.org/videostreaming/JustCef
 * branch            cccea81b401f545aaa06b88e9f82bc806cc0fcbf -> FETCH_HEAD
https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
```

Trying to install it from unstable returns this error
```
(stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘grayjay-9’ in /nix/store/4h7mqr46rfplh04x6rqrkm6wi4abljfq-nixos-unstable/nixos-unstable/pkgs/by-name/gr/grayjay/package.nix:191 has an unfree license (‘sfl’), refusing to evaluate.
```

### Notify maintainers

@samfundev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448090
