From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: proxysql
Date: Mon, 27 Jul 2026 18:40:58 +0000
Message-ID: <546381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546381
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix build .#proxysql ` on current `master` and `release-26.05`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[~] # nix shell nixpkgs#proxysql
error: builder for '/nix/store/jnp7xnlfj00b4l61lswsh5r0krsmjbir-proxysql-3.0.2.drv' failed with exit code 2;
       last 25 log lines:
       >   CC       ../lib/curlx/libcurltool_la-strdup.lo
       >   CC       ../lib/curlx/libcurltool_la-strerr.lo
       >   CC       ../lib/curlx/libcurltool_la-strparse.lo
       >   CC       ../lib/curlx/libcurltool_la-timediff.lo
       >   CC       ../lib/curlx/libcurltool_la-timeval.lo
       >   CC       ../lib/curlx/libcurltool_la-version_win32.lo
       >   CC       ../lib/curlx/libcurltool_la-wait.lo
       >   CC       ../lib/curlx/libcurltool_la-warnless.lo
       >   CC       ../lib/curlx/libcurltool_la-winapi.lo
       >   CC       toolx/curl-tool_time.o
       >   CC       curl-tool_ca_embed.o
       >   CCLD     curlinfo
       >   CCLD     curl
       >   CCLD     libcurltool.la
       > make[3]: Leaving directory '/build/source/deps/curl/curl/src'
       > Making all in scripts
       > make[3]: Entering directory '/build/source/deps/curl/curl/scripts'
       > make[3]: Nothing to be done for 'all'.
       > make[3]: Leaving directory '/build/source/deps/curl/curl/scripts'
       > make[3]: Entering directory '/build/source/deps/curl/curl'
       > make[3]: Nothing to be done for 'all-am'.
       > make[3]: Leaving directory '/build/source/deps/curl/curl'
       > make[2]: Leaving directory '/build/source/deps/curl/curl'
       > make[1]: Leaving directory '/build/source/deps'
       > make: *** [Makefile:269: build_deps_default] Error 2
       For full logs, run:
          nix log /nix/store/jnp7xnlfj00b4l61lswsh5r0krsmjbir-proxysql-3.0.2.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.f00eddb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
 - nixpkgs: `/nix/store/w1idak7r9lxgnbhml3r890ayid38m796-source`

### Notify maintainers

@dasJ @helsinki-Jo @Scriptkiddi @SlothOfAnarchy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546381
