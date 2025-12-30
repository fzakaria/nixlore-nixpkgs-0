From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: filezilla
Date: Tue, 30 Dec 2025 05:24:18 +0000
Message-ID: <475229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475229
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

build the src attribute

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ad4yzhl1snvff39gjnljb9swjv2nqi2h-FileZilla3-r11309.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309
       Last 25 log lines:
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/ax_check_link_flag.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/check_clock_gettime.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/check_thread_local.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/src
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/src/commonui
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/pt_BR.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/sk_SK.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/th_TH.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/zh_CN.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/ax_check_define.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/check_atomic.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/check_steady_clock.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/fz_checkversion.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/wxwin.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/ta.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/icopyhookw.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/bg_BG.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/src/commonui/Makefile.am
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/vi_VN.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/ax_check_compile_flag.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/m4/ax_cxx_compile_stdcxx_17.m4
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/co.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/da.po
       > A    /nix/store/wbpyqza5fsf8zkq8p3pj44j8dsw8y2d7-FileZilla3-r11309/locales/en.po
       > svn: E000104: Error running context: Connection reset by peer
       For full logs, run:
         nix log /nix/store/ad4yzhl1snvff39gjnljb9swjv2nqi2h-FileZilla3-r11309.drv
```

### Additional context

full logs: https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/filezilla.src.log

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251204.4c25e2d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `not found`

### Notify maintainers

@pSub 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475229
