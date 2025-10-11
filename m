From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libopenglrecorder
Date: Sat, 11 Oct 2025 02:44:13 +0000
Message-ID: <450876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450876
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p superTuxKart

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

TODO

### Relevant log output
```console
libopenglrecorder> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
libopenglrecorder>   Compatibility with CMake < 3.5 has been removed from CMake.
libopenglrecorder> 
libopenglrecorder>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
libopenglrecorder>   to tell CMake that the project requires at least <min> but has been updated
libopenglrecorder>   to work with policies introduced by <max> or earlier.
libopenglrecorder> 
libopenglrecorder>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
libopenglrecorder> 
libopenglrecorder> 
libopenglrecorder> -- Configuring incomplete, errors occurred!
```
### Additional context

https://github.com/NixOS/nixpkgs/issues/445447

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

### Notify maintainers

@OPNA2608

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450876
