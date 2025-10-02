From: "poseidon-rises" <poseidon-rises@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-search-tv: Empty output
Date: Thu, 02 Oct 2025 18:14:30 +0000
Message-ID: <448045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448045
X-GitHub-Login: poseidon-rises
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When building the `nix-search-tv` package on the latest commit, the result folder is empty.

### Steps to reproduce

Run `nix build nixpkgs#nix-search-tv`, and check the result folder. It will lack the `bin` output folder which was in the previous package version `2.2.1`.

### Expected behaviour

The output folder should contain the `bin` folder with the `nix-search-tv` binary.

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/lmyv07pr5k2ska3yxwzd2v17mv5cj9kw-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/nix-search-tv
package github.com/3timeslazy/nix-search-tv/cmd/nix-search-tv
        imports github.com/3timeslazy/nix-search-tv/cmd
        imports github.com/3timeslazy/nix-search-tv/config
        imports github.com/3timeslazy/nix-search-tv/indexes/indices
        imports github.com/3timeslazy/nix-search-tv/indexer
        imports github.com/3timeslazy/nix-search-tv/indexer/jsonstream
        imports encoding/json/jsontext: build constraints exclude all Go files in /nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/encoding/json/jsontext
Running phase: checkPhase
# github.com/3timeslazy/nix-search-tv/cmd/nix-search-tv
package github.com/3timeslazy/nix-search-tv/cmd/nix-search-tv
        imports github.com/3timeslazy/nix-search-tv/cmd
        imports github.com/3timeslazy/nix-search-tv/config
        imports github.com/3timeslazy/nix-search-tv/indexes/indices
        imports github.com/3timeslazy/nix-search-tv/indexer
        imports github.com/3timeslazy/nix-search-tv/indexer/jsonstream
        imports encoding/json/jsontext: build constraints exclude all Go files in /nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/encoding/json/jsontext
FAIL    github.com/3timeslazy/nix-search-tv/cmd/nix-search-tv [setup failed]
FAIL
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/95gvia83xdbnilqh50bs09cvilg41azi-nix-search-tv-2.2.2
checking for references to /build/ in /nix/store/95gvia83xdbnilqh50bs09cvilg41azi-nix-search-tv-2.2.2...
patching script interpreter paths in /nix/store/95gvia83xdbnilqh50bs09cvilg41azi-nix-search-tv-2.2.2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250928.e9f00bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`



### Notify maintainers


@GaetanLepage 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/448045
