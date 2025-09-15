From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: peertube: 7.2.3 -> 7.3.0
Date: Mon, 15 Sep 2025 09:12:01 +0000
Message-ID: <443106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443106
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

peertube

### Upstream version

7.3.0

### Nixpkgs version

7.2.3

### Changelog

https://github.com/Chocobozzz/PeerTube/releases/tag/v7.3.0

### Additional context

I tried a naive nixos-update and pointing `service.peertube.package` to my fork, but the build failed when trying to download resources from the sandbox. 

Here is the error message:

```
building '/nix/store/bii23x7lw81h1d43kaayq9qqjg9hknfl-source.drv'...

trying https://github.com/Chocobozzz/PeerTube/archive/refs/tags/v7.3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
copying path '/nix/store/1hpcfr5dq4l5jr9gxhpm9r5pycvih68s-fixup-yarn-lock' from 'https://cache.nixos.org'...
copying path '/nix/store/s2cz8r7qjan8lj5hbfpcvk8clynn23b3-nodejs-20.19.5-dev' from 'https://cache.nixos.org'...
100 28.8M    0 28.8M    0     0  9363k      0 --:--:--  0:00:03 --:--:-- 10.6M
unpacking source archive /build/download.tar.gz
building '/nix/store/r4r32y16zksbhzfslgprcd94wb24pjsi-peertube-7.3.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/92w03xi6d082dnyp0jc3nybfnfb5r598-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/s1lxh4pk397dav125yb357a6hip3aq51-offline".
Done in 0.04s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
error Can't make a request in offline mode ("https://registry.yarnpkg.com/_types_body_parser___body_parser_1.19.6.tgz")
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
error: builder for '/nix/store/r4r32y16zksbhzfslgprcd94wb24pjsi-peertube-7.3.0.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/92w03xi6d082dnyp0jc3nybfnfb5r598-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/s1lxh4pk397dav125yb357a6hip3aq51-offline".
       > Done in 0.04s.
       > yarn install v1.22.22
       > [1/4] Resolving packages...
       > [2/4] Fetching packages...
       > error Can't make a request in offline mode ("https://registry.yarnpkg.com/_types_body_parser___body_parser_1.19.6.tgz")
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       For full logs, run:
         nix-store -l /nix/store/r4r32y16zksbhzfslgprcd94wb24pjsi-peertube-7.3.0.drv
```

### Notify maintainers

@immae @Izorkin @stevenroose 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443106
