From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Awesome
Date: Sat, 23 May 2026 12:33:45 +0000
Message-ID: <523345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523345
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix shell nixpkgs#awesome`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329553441

### Relevant log output
```console
Result: 1
Error:
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
        [C]: in function 'fromarray'
        ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
        ...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
        [C]: in function 'require'
        ...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
        (...tail calls...)
        /build/source/tests/examples/shims/awesome.lua:57: in main chunk
        [C]: in function 'require'
        /build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
        /build/source/tests/examples/awful/template.lua:2: in main chunk
        [C]: in ?
[ 84%] Built target generate-examples
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`

### Notify maintainers

@lovek323 @rasendubi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523345
