From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guitarix
Date: Tue, 24 Feb 2026 17:17:08 +0000
Message-ID: <493717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493717
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Latest nixos-rebuild fails during compilation of guitarix.  Tried against master branch with same results.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322298341

### Relevant log output

```console
error: Cannot build '/nix/store/3fja62dkxbx9zxvj7dambbvgaw3i648z-guitarix-0.47.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8z6qg60c76jmmjlz9hxcf2ldmh5vjl05-guitarix-0.47.0
       Last 25 log lines:
       > Checking for program 'perl'              : /nix/store/4pfrhja4j3j5g4iwssn9w43sgihdf4wl-perl-5.42.0/bin/perl
       > Checking for program 'intltool-merge'    : /nix/store/15fmiyvvrfrzfpysg3ybz7aclmksajxp-intltool-0.51.0/bin/intltool-merge
       > Checking for 'g++' (C++ compiler)        : g++
       > Checking for program 'pkg-config'        : pkg-config
       > Checking for 'sndfile'                   : yes
       > Checking for header fftw3.h              : yes
       > Checking for 'fftw3f'                    : yes
       > Checking for 'jackd1'                    : not found
       > Checking for 'jackd2'                    : yes
       > Checking for 'gmodule-export-2.0'        : yes
       > Checking for 'libcurl'                   : yes
       > /build/source/trunk/waftools/sassc.py:6: SyntaxWarning: invalid escape sequence '\*'
       >   defn = re.compile(' *\* *([-a-zA-Z0-9_]+) *: *([-a-zA-Z0-9_.]+)').match
       > Checking for program 'sassc'             : /nix/store/niydf68fyjp4wzcbm559brir4raakha2-sassc-3.6.2/bin/sassc
       > Checking for 'gthread-2.0'               : yes
       > Checking for 'glibmm-2.4'                : yes
       > Checking for 'gtk+-3.0'                  : yes
       > Checking for 'gtkmm-3.0'                 : yes
       > Checking for 'giomm-2.4'                 : yes
       > Checking for header ladspa.h             : yes
       > Checking for 'lrdf'                      : yes
       > Checking for 'lilv-0'                    : yes
       > Checking for boost-system                : no
       > The configuration failed
       > (complete log in /build/source/trunk/build/config.log)
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
```

### Notify maintainers

@Lord-Valen @anderssorby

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493717
