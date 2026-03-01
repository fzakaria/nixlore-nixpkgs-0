From: "parthkalgaonkar" <parthkalgaonkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: or-tools: Build failure from pip trying to download setuptools
Date: Sun, 01 Mar 2026 12:39:49 +0000
Message-ID: <495509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495509
X-GitHub-Login: parthkalgaonkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Installation fails with pip not being able to find a suitable setuptools version

### Steps to reproduce

`nix-shell -p or-tools`

### Expected behaviour

Package should build and install

### Screenshots

_No response_

### Relevant log output
```console
> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
       > Processing ./python
       >   Installing build dependencies ... error
       >   error: subprocess-exited-with-error
       >
       >   × installing build dependencies did not run successfully.
       >   │ exit code: 1
       >   ╰─> [8 lines of output]
       >       WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
       >       WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff567d550>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/setuptools/
       >       WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57ee210>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/setuptools/
       >       WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57ee490>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/setuptools/
       >       WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57ee710>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/setuptools/
       >       WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57ee990>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/setuptools/
       >       ERROR: Could not find a version that satisfies the requirement setuptools>=40.8.0 (from versions: none)
       >       ERROR: No matching distribution found for setuptools>=40.8.0
       >       [end of output]
       >
       >   note: This error originates from a subprocess, and is likely not a problem with pip.
       > ERROR: Failed to build 'file:///build/source/build/python' when installing build dependencies
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@andersk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495509
