From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.ifcopenshell
Date: Sun, 13 Sep 2026 06:20:46 +0000
Message-ID: <562782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562782
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build python314Packages.ifcopenshell

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra keeps giving 500 errors

### Relevant log output
```console
/build/source/src/ifcgeom/mapping/IfcCShapeProfileDef.cpp:59:30: error: converting to ‘boost::optional<double>’ from initializer list would use explicit constructor ‘constexpr boost::optional<T>::optional(U&&) [with U = double&; typename>
/nix/store/kfyd72dw5vfdx12rwqnd8vrivq7r947c-boost-1.91.0-dev/include/boost/optional/detail/union_optional.hpp:395:24: note: ‘constexpr boost::optional<T>::optional(U&&) [with U = double&; typename std::enable_if<std::is_constructible<T, >
  395 |     constexpr explicit optional(U&& v)
      |                        ^~~~~~~~
/build/source/src/ifcgeom/mapping/IfcCShapeProfileDef.cpp:59:30: error: converting to ‘boost::optional<double>’ from initializer list would use explicit constructor ‘constexpr boost::optional<T>::optional(U&&) [with U = double&; typename>
   59 |         return profile_helper(m4, {
      |                ~~~~~~~~~~~~~~^~~~~~
   60 |                 {{-x,-y},{f2}},
      |                 ~~~~~~~~~~~~~~~
   61 |                 {{x,-y},{f2}},
      |                 ~~~~~~~~~~~~~~
   62 |                 {{x,-y + d2}},
      |                 ~~~~~~~~~~~~~~
   63 |                 {{x - d1,-y + d2}},
      |                 ~~~~~~~~~~~~~~~~~~~
   64 |                 {{x - d1,-y + d1},{f1}},
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~
   65 |                 {{-x + d1,-y + d1},{f1}},
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~
   66 |                 {{-x + d1,y - d1},{f1}},
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~
   67 |                 {{x - d1,y - d1},{f1}},
      |                 ~~~~~~~~~~~~~~~~~~~~~~~
   68 |                 {{x - d1,y - d2}},
      |                 ~~~~~~~~~~~~~~~~~~
   69 |                 {{x,y - d2}},
      |                 ~~~~~~~~~~~~~ 
   70 |                 {{x,y},{f2}},
      |                 ~~~~~~~~~~~~~ 
   71 |                 {{-x,y},{f2}}
      |                 ~~~~~~~~~~~~~ 
   72 |         });
      |         ~~                    
/nix/store/kfyd72dw5vfdx12rwqnd8vrivq7r947c-boost-1.91.0-dev/include/boost/optional/detail/union_optional.hpp:395:24: note: ‘constexpr boost::optional<T>::optional(U&&) [with U = double&; typename std::enable_if<std::is_constructible<T, >
  395 |     constexpr explicit optional(U&& v)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11.20260908.d6524aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: ~/.config/nix/nix.conf:/nix/store/r4av557y77ipkxirm9p27adq6f7a70lx-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:~/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:~/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/<username>/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i3x3d9ym1ja94vpjn14in2snyg2rpnnn-lix-2.95.2/share`
 - nixpkgs: `/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source`

### Notify maintainers

@imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562782
