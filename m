From: "Malc832" <Malc832@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstudio
Date: Sun, 28 Jun 2026 16:20:33 +0000
Message-ID: <536357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536357
X-GitHub-Login: Malc832
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi rStudio Fails to compile / hangs for hours

Here is the output
>>

rstudio> [100%] Linking CXX executable rsession
rstudio> /nix/store/39lyf5g2iz4jd2r6q4g5whk9vw09zglj-binutils-2.46/bin/ld.bfd: warning: libboost_date_time.so.1.89.0, needed by /nix/store/2vzbcr5svb0zfzp3j9s5x22wkiqjm3p5-soci-4.1.2/lib/libsoci_sqlite3.so, may conflict with libboost_date_time.so.1.90.0
rstudio> [100%] Built target rsession
rstudio> [100%] Building desktop (Electron x86_64)
rstudio> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio>
rstudio> > rstudio@99.9.9-dev+999 package
rstudio> > electron-forge package
rstudio>

rstudio>   [
rstudio>   3
rstudio>   2
rstudio>   m
rstudio>   ✔
rstudio>
rstudio>   [
rstudio>   3
rstudio>   9m
rstudio>   C
rstudio>   h
rstudio>   e
rstudio>   c
rstudio>   k
rstudio>   i
rstudio>   n
rstudio>   g
rstudio>   y
rstudio>   o
rstudio>   u
rstudio>   r
rstudio>   s
rstudio>   y
rstudio>   s
rstudio>   t
rstudio>   e
rstudio>   m

rstudio>   m
rstudio>   2m
rstudio>   m
rstudio>   2m
rstudio>   m
rstudio>   2m  i
rstudio>   o
rstudio>   n

### Steps to reproduce

added to a module than tried to update

https://github.com/user-attachments/assets/35069d97-82d9-4215-9048-21711236f325

### Expected behaviour

install

### Screenshots

Screenshot from my second try

### Relevant log output
```console
Here is the output
>>


rstudio> [100%] Linking CXX executable rsession
rstudio> /nix/store/39lyf5g2iz4jd2r6q4g5whk9vw09zglj-binutils-2.46/bin/ld.bfd: warning: libboost_date_time.so.1.89.0, needed by /nix/store/2vzbcr5svb0zfzp3j9s5x22wkiqjm3p5-soci-4.1.2/lib/libsoci_sqlite3.so, may conflict with libboost_date_time.so.1.90.0
rstudio> [100%] Built target rsession
rstudio> [100%] Building desktop (Electron x86_64)
rstudio> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rstudio>
rstudio> > rstudio@99.9.9-dev+999 package
rstudio> > electron-forge package
rstudio>

rstudio>   [
rstudio>   3
rstudio>   2
rstudio>   m
rstudio>   ✔
rstudio>
rstudio>   [
rstudio>   3
rstudio>   9m
rstudio>   C
rstudio>   h
rstudio>   e
rstudio>   c
rstudio>   k
rstudio>   i
rstudio>   n
rstudio>   g
rstudio>   y
rstudio>   o
rstudio>   u
rstudio>   r
rstudio>   s
rstudio>   y
rstudio>   s
rstudio>   t
rstudio>   e
rstudio>   m

rstudio>   m
rstudio>   2m
rstudio>   m
rstudio>   2m
rstudio>   m
rstudio>   2m  i
rstudio>   o
rstudio>   n
```
### Additional context

_No response_

### System metadata

malc@Malc-nixos:/etc/nixos/Programs/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11pre1022855.e73de5be04e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/fhzxfsn1qknfgp5kkx8d46cmc042gfj2-nixos/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536357
