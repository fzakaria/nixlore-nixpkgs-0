From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guitarix
Date: Tue, 24 Feb 2026 23:06:28 +0000
Message-ID: <493833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493833
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#guitarix

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/322298341

### Relevant log output

```console
❯ nix build .#guitarix                     
error: builder for '/nix/store/3fja62dkxbx9zxvj7dambbvgaw3i648z-guitarix-0.47.0.drv' failed with exit code 1;
       last 25 log lines:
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
       For full logs, run 'nix log /nix/store/3fja62dkxbx9zxvj7dambbvgaw3i648z-guitarix-0.47.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/rssxk1kmjmz3jgcv02v5yahfdf4dz7vd-plasma-workspace-6.6.0/etc/xdg/nix/nix.conf:/nix/store/w2rnc5m864hkvblw172ilrl06nx00ydg-kglobalacceld-6.6.0/etc/xdg/nix/nix.conf:/nix/store/4dql1byrxwdrls695awb7s7dqchsaipg-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9lqr8i2cr813ggijip1s04f8jppwr731-lix-2.93.3/share`
 - nixpkgs: `/nix/store/bvmq9kfpjvc8vcgl43lv4r8qc2fs8rh9-nixpkgs-patched`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/493833
