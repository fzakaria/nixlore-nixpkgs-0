From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ndi-6
Date: Wed, 27 Aug 2025 22:16:39 +0000
Message-ID: <437690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437690
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Install ndi-6 or obs-studio-plugin.distroav

(See #422108)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/ylqywkh3mg43nydwmmvcjg8wzpzh9j08-Install_NDI_SDK_v6_Linux.tar.gz.drv':
         specified: sha256-10pxvHLYbQ1p3NKSTC1I3YAFkPbYSCenXTEWukqy5TY=
            got:    sha256-C99mJkUn+L43+iLt3SuFFLmGilik2D+AoH2+tHnuFNQ=
error: Cannot build '/nix/store/niwpbzhyk1hjqvqjl4k1p1h7xy0bdrh3-ndi-6-6.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lkrfy4rp0mdvp9i6wkbb146bzm9lrmbr-ndi-6-6.2.0
```

### Additional context

I couldn't find any conversation (other than #422108) on this issue. Why does the sha256 keep changing from the one specified in the derivation? There is probably a better fix for this than just saving the new sha256 as it should obviously not be changing in the first place.

Related to #422537

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.10, NixOS, 25.11 (Xantusia), 25.11.20250825.5c67ef1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/adsi7cy3hb389ilsw3x8h2ng5vcyc8qf-source`


### Notify maintainers

@globule655 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437690
