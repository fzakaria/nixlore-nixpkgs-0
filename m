From: "Alexuty07" <Alexuty07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epsonscan2
Date: Sun, 04 Jan 2026 10:50:52 +0000
Message-ID: <476824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476824
X-GitHub-Login: Alexuty07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build "github:NixOS/nixpkgs/nixos-unstable#epsonscan2"`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317834331

### Relevant log output

```console
error: Cannot build '/nix/store/krbn9q2zkwiplhq1nrxwqk2hihj66x9v-epsonscan2-6.7.70.0-01-2025.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/cqj3mjqhngzjdqfs6vmwvfgdp567k2zm-epsonscan2-6.7.70.0-01-2025
       Last 25 log lines:
       >   275 | z_size_t ZEXPORT gzfwrite(buf, size, nitems, file)
       >       |                  ^~~~~~~~
       > /build/source/thirdparty/zlib/gzwrite.c: In function 'gzputc':
       > /build/source/thirdparty/zlib/gzwrite.c:305:13: warning: old-style function definition [-Wold-style-definition]
       >   305 | int ZEXPORT gzputc(file, c)
       >       |             ^~~~~~
       > /build/source/thirdparty/zlib/gzwrite.c: In function 'gzputs':
       > /build/source/thirdparty/zlib/gzwrite.c:353:13: warning: old-style function definition [-Wold-style-definition]
       >   353 | int ZEXPORT gzputs(file, str)
       >       |             ^~~~~~
       > /build/source/thirdparty/zlib/gzwrite.c: In function 'gzflush':
       > /build/source/thirdparty/zlib/gzwrite.c:554:13: warning: old-style function definition [-Wold-style-definition]
       >   554 | int ZEXPORT gzflush(file, flush)
       >       |             ^~~~~~~
       > /build/source/thirdparty/zlib/gzwrite.c: In function 'gzsetparams':
       > /build/source/thirdparty/zlib/gzwrite.c:586:13: warning: old-style function definition [-Wold-style-definition]
       >   586 | int ZEXPORT gzsetparams(file, level, strategy)
       >       |             ^~~~~~~~~~~
       > /build/source/thirdparty/zlib/gzwrite.c: In function 'gzclose_w':
       > /build/source/thirdparty/zlib/gzwrite.c:628:13: warning: old-style function definition [-Wold-style-definition]
       >   628 | int ZEXPORT gzclose_w(file)
       >       |             ^~~~~~~~~
       > [ 60%] Linking CXX shared library /tmp/build/libepsonscan2.so
       > [ 60%] Built target epsonscan2
       > make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/7nvf66nqr09mvcvbm3rpgdx4sasqqz3r-nixpkgs/nixpkgs`

### Notify maintainers

@james-atkins 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476824
