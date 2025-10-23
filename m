From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: digikam
Date: Thu, 23 Oct 2025 09:10:07 +0000
Message-ID: <454830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454830
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A digikam`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310538579

### Relevant log output

```console
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/n8w3y2y9024n2h5vbanvvivz0prp8giz-digikam-8.7.0.drv' failed with exit code 1;
       last 25 log lines:
       > [135/3522] Building CXX object core/libs/dimg/CMakeFiles/core_dimg_obj.dir/filters/icc/iccsettings.cpp.o
       > [136/3522] Building CXX object core/libs/dimg/CMakeFiles/core_dimg_obj.dir/filters/icc/icctransformfilter.cpp.o
       > In file included from /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/app/utils/digikam_globals_p.h:44,
       >                  from /build/source/core/libs/dimg/filters/icc/icctransformfilter.cpp:25:
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    46 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > [137/3522] Building CXX object core/libs/dimg/CMakeFiles/core_dimg_obj.dir/filters/lc/localcontrastsettings.cpp.o
       > In file included from /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/libs/dimg/filters/lc/localcontrastsettings.cpp:41:
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    46 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > [138/3522] Building CXX object core/libs/dimg/CMakeFiles/core_dimg_obj.dir/filters/lc/localcontrastfilter.cpp.o
       > In file included from /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/app/utils/digikam_globals_p.h:44,
       >                  from /build/source/core/libs/dimg/filters/lc/localcontrastfilter.cpp:30:
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    46 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/dajqzw4ps5k3qqgvf0z7rnd0mkmcixva-ki18n-6.19.0-dev/include/KF6/KI18n/klocalizedcontext.h:46:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/n8w3y2y9024n2h5vbanvvivz0prp8giz-digikam-8.7.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`



### Notify maintainers

@K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454830
