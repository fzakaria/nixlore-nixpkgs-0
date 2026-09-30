From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zotero
Date: Wed, 30 Sep 2026 15:02:26 +0000
Message-ID: <568692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568692
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On a linux computer, run
```
nix build github:NixOs/nixpkgs/b4fd65b198c599cbe814fcb9f42d25d021595ec9#zotero
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347792917

### Relevant log output

```console
>  extracting: chrome/en-US/locale/en-US/global/printdialog.properties
       >  extracting: chrome/en-US/locale/en-US/global/resetProfile.properties
       >  extracting: chrome/en-US/locale/en-US/global/security/caps.properties
       >  extracting: chrome/en-US/locale/en-US/global/security/csp.properties
       >  extracting: chrome/en-US/locale/en-US/global/viewSource.properties
       >  extracting: chrome/en-US/locale/en-US/global/wizard.properties
       >  extracting: chrome/en-US/locale/en-US/global-platform/mac/accessible.properties
       >  extracting: chrome/en-US/locale/en-US/global-platform/mac/platformKeys.properties
       >  extracting: chrome/en-US/locale/en-US/global-platform/unix/accessible.properties
       >  extracting: chrome/en-US/locale/en-US/global-platform/win/accessible.properties
       >  extracting: chrome/en-US/locale/en-US/global-platform/win/platformKeys.properties
       >  extracting: chrome/en-US/locale/en-US/mozapps/profile/profileSelection.properties
       >  extracting: chrome/en-US/locale/en-US/mozapps/update/updates.properties
       >  extracting: chrome/en-US/locale/en-US/passwordmgr/passwordmgr.properties
       >  extracting: chrome/en-US/locale/en-US/pipnss/nsserrors.properties
       >  extracting: chrome/en-US/locale/en-US/pippki/pippki.properties
       >  extracting: chrome/en-US/locale/en-US/places/places.properties
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > grep: warning: stray \ before /
       > AboutTranslations: \{ and ^  }, not found in modules/ActorManagerParent.sys.mjs -- aborting
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/568692
