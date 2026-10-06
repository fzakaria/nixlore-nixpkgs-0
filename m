From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: Archipelago 0.6.7 -> 0.6.8
Date: Tue, 06 Oct 2026 16:19:56 +0000
Message-ID: <570932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570932
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

Archipelago

### Upstream version

0.6.8

### Nixpkgs version

0.6.7

### Changelog

https://github.com/ArchipelagoMW/Archipelago/releases/tag/0.6.8

### Additional context

Well, I tried updating this on my own, by bumping the version number and changing the hash to be correct, but I seem to have run into the Vendored OpenSSL issue https://github.com/NixOS/nixpkgs/issues/570550 when attempting to build the package...
```
patchelf: getting info about '/nix/store/vf4jslb0gmdsyfv4rw0ak8i4n9pr3q9c-archipelago-0.6.8/lib/opt/Archipelago/EnemizerCLI/System.Security.Cryptography.Native.OpenSsl.so': No such file or directory
error: builder for '/nix/store/1c4c96w0sij7l8bwi2g4n8cbanjkxz9s-archipelago-0.6.8.drv' failed with exit code 1;
       last 14 log lines:
       > Using udevCheckHook
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Running phase: dropIconThemeCache
       > Running phase: mimeinfoPreFixupPhase
       > Running phase: fixupPhase
       > patchelf: getting info about '/nix/store/vf4jslb0gmdsyfv4rw0ak8i4n9pr3q9c-archipelago-0.6.8/lib/opt/Archipelago/EnemizerCLI/System.Security.Cryptography.Native.OpenSsl.so': No such file or directory
```


### Notify maintainers

@pyrox0 
@IQubic 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570932
