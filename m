From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perlPackages.DBDCSV 0.60
Date: Thu, 18 Jun 2026 14:17:44 +0000
Message-ID: <532996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532996
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Add package to your config, rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331481609

### Relevant log output

```console
error: builder for '/nix/store/hxkai0s5ipizp1pn57xa8gykgxzsjxi5-perl5.42.0-DBD-CSV-0.60.drv' failed with exit code 2;
       last 25 log lines:
       >
       >  [for Statement "drop table testad"] at t/70_csv.t line 93.
       >
       > #   Failed test 'drop table'
       > #   at t/70_csv.t line 93.
       > # Looks like you failed 3 tests of 73.
       > t/70_csv.t ................ Dubious, test returned 3 (wstat 768, 0x300)
       > Failed 3/73 subtests
       > t/71_csv-ext.t ............ ok
       > t/72_csv-schema.t ......... ok
       > t/73_csv-case.t ........... ok
       > t/74-class.t .............. ok
       > t/80_rt.t ................. ok
       > t/82_free_unref_scalar.t .. ok
       > t/85_error.t .............. ok
       >
       > Test Summary Report
       > -------------------
       > t/70_csv.t              (Wstat: 768 (exited 3) Tests: 73 Failed: 3)
       >   Failed tests:  43-45
       >   Non-zero exit status: 3
       > Files=25, Tests=1582,  5 wallclock secs ( 0.13 usr  0.05 sys +  4.49 cusr  0.83 csys =  5.50 CPU)
       > Result: FAIL
       > Failed 1/25 test programs. 3/1582 subtests failed.
       > make: *** [Makefile:877: test_dynamic] Error 255
       For full logs, run:
           nix log /nix/store/hxkai0s5ipizp1pn57xa8gykgxzsjxi5-perl5.42.0-DBD-CSV-0.60.drv
error: 1 dependencies of derivation '/nix/store/6jgk1k615fnpqpn5mj58g3hji36n81kl-parallel-full-20260422.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8j8k9dixyx1ylahkgzsh3c8rw9jvgdzh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/141cij9k4iinf369i2dwpsg0zshvr4wy-parallel-full-20260422_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ski541kh5gv615lr8kfdvbfk3mvnl6gx-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p2ranwdzwdxd82hkwxy29hdh36yhn5g6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/slkab96jp58xmpjp0xg5i2chjbmik69j-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/89fvwmz6cgjj1ya8j435s744kmgiiwc1-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0a0l5l35887q3r01smi9l8cqk0nim03l-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bxj934acjxarilrlymqd292b3z9b9xc6-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r76mhmawfwl70pm4d98mzlf1aqcp51nr-unit-script-mandb-start.drv' failed to build
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error (ignored): error: failed to read compressed data (Lzma library error:  No progress is possible)
error: 1 dependencies of derivation '/nix/store/m765vjp9mfck5cmsjymzzs6ra1f3k53g-nixos-system-NixMachine-26.05.20260611.a037402.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260606.9b69646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/fw7gr61fwkh23sjaapvyymv7rc5zlqwq-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/qiq8caxqaq7l861ra0rzm9xhgxwmnc0m-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/crirvddmgq2i9jjj4lysnnf7qnnn7n3h-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/czgkz14jgyp1inif7gv3jf2rr0znmh3k-source`
```

### Notify maintainers

This package has no maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532996
