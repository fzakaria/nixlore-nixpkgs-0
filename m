From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zotero
Date: Mon, 30 Nov 2026 19:03:15 +0000
Message-ID: <595728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595728
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`zotero` is the `home.packages` of my Home Manager config. Home Manager tried to build `zotero` as part of `home-manager switch`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/w1n1i9l0149ghds7pwvhn29zi65zx3gn-zotero-pdf-reader-10.0.9-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bd21vcz32fhyfqvk52cahilpj137gmax-zotero-pdf-reader-10.0.9-npm-deps
       Last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gbhxarm7v3bc6z30crgxl9yw53l4495g-source/reader
       > source root is reader
       > Running phase: patchPhase
       > applying patch /nix/store/dv2h4agryaihp92acrgini788y9kv2za-pdf-reader-locales.patch
       > patching file webpack.zotero-locale-plugin.js
       > Hunk #1 succeeded at 157 (offset 105 lines).
       > applying patch /nix/store/dprsfwd9fkjj6zdj2jkmrg3cxapf5f6h-pdf-reader-build-fix.patch
       > patching file pdfjs/build
       > Hunk #1 succeeded at 26 (offset 12 lines).
       > patchPhase completed in 15 minutes 5 seconds
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > warning: 2 out of 1700 packages (0.1%) are missing 'resolved' URLs and will not be cached.
       > warning: Packages without 'resolved' URLs:
       > warning:   - epubjs/epub.js
       > warning:   - epubjs
       > Error: couldn't fetch node_modules/@babel/helper-remap-async-to-generator at https://registry.npmjs.org/@babel/helper-remap-async-to-generator/-/helper-remap-async-to-generator-7.22.20.tgz: unknown error
       >
       > Caused by:
       >     [55] Failed sending data to the peer
       For full logs, run:
         nix log /nix/store/w1n1i9l0149ghds7pwvhn29zi65zx3gn-zotero-pdf-reader-10.0.9-npm-deps.drv
error: Cannot build '/nix/store/w0zb9n7h2r1jy068qw841pd77vkgjly0-zotero-pdf-reader-10.0.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rq0zbhsh365l7zny2agzg8yjfk8ygwxg-zotero-pdf-reader-10.0.9
error: Cannot build '/nix/store/53g5jrgdy60aykx79h8j2f552qc06vvz-zotero-10.0.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ams1489gk74z5g9dwkcj9dsh565125na-zotero-10.0.9
error: Cannot build '/nix/store/z1jv3cvc26hfqqlymdk9j2p66l07mmjb-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0whgx0iizj0mhnm8xns2z6h6f20ldzhm-home-manager-path
error: Cannot build '/nix/store/j085f3pgd0wr6rl29w1asflrylkv58vp-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mslns6qhky494406xz572dgxwrzscpbk-home-manager-generation
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@Mynacol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595728
