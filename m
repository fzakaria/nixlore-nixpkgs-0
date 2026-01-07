From: "mprasil" <mprasil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl540Packages.SDL: Fails to install: builder failed with exit code 255
Date: Wed, 07 Jan 2026 16:54:01 +0000
Message-ID: <477802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477802
X-GitHub-Login: mprasil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package is failing to build:

```
error: Cannot build '/nix/store/kc3ssc6lbg2zpg8x8h60xik1falg1mc9-perl5.40.0-SDL-2.548.drv'.
       Reason: builder failed with exit code 255.
       Output paths:
         /nix/store/7hizs7qr1iafkbiclfymaiynl7rj0drh-perl5.40.0-SDL-2.548
         /nix/store/qxgd2p69wjlbckri5zqm4birfva5azf5-perl5.40.0-SDL-2.548-devdoc
       Last 25 log lines:
       > t/sdlx_sound.t                (Wstat: 139 (Signal: SEGV, dumped core) Tests: 7 Failed: 0)
       >   Non-zero wait status: 139
       > t/sdlx_sprite.t               (Wstat: 139 (Signal: SEGV, dumped core) Tests: 13 Failed: 0)
       >   Non-zero wait status: 139
       >   Parse errors: No plan found in TAP output
       > t/sdlx_sprite_animated.t      (Wstat: 139 (Signal: SEGV, dumped core) Tests: 20 Failed: 0)
       >   Non-zero wait status: 139
       >   Parse errors: No plan found in TAP output
       > t/sdlx_surface.t              (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
       >   Non-zero wait status: 139
       >   Parse errors: No plan found in TAP output
       > t/sdlx_text.t                 (Wstat: 139 (Signal: SEGV, dumped core) Tests: 13 Failed: 0)
       >   Non-zero wait status: 139
       > t/sdlx_validate.t             (Wstat: 139 (Signal: SEGV, dumped core) Tests: 9 Failed: 0)
       >   Non-zero wait status: 139
       >   Parse errors: No plan found in TAP output
       > t/smpeg.t                     (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
       >   Non-zero wait status: 139
       > t/ttf.t                       (Wstat: 139 (Signal: SEGV, dumped core) Tests: 65 Failed: 0)
       >   Non-zero wait status: 139
       > t/ttf_font.t                  (Wstat: 139 (Signal: SEGV, dumped core) Tests: 6 Failed: 0)
       >   Non-zero wait status: 139
       > Files=58, Tests=3146, 146 wallclock secs ( 0.42 usr  0.18 sys + 78.42 cusr  6.72 csys = 85.74 CPU)
       > Result: FAIL
       > Failed 54/58 test programs. 1/3146 subtests failed.
       For full logs, run:
         nix log /nix/store/kc3ssc6lbg2zpg8x8h60xik1falg1mc9-perl5.40.0-SDL-2.548.drv
```

### Steps to reproduce

Install the `perl540Packages.SDL` in any way - for example: `nix shell nixpkgs/nixos-25.11#perl540Packages.SDL`

### Expected behaviour

Package installs successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260105.3c9db02`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/05zq22ry219543phf7q87d883kxl6ry7-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477802
