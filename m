From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: intel-ocl while web.archive.org is down
Date: Thu, 20 Nov 2025 13:01:56 +0000
Message-ID: <463471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463471
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build intel-ocl while web.archive.org is down

https://github.com/user-attachments/assets/71b83906-f673-4aea-93f1-06f33aaaa6f6
https://github.com/user-attachments/assets/ce5f09e5-eea9-4a60-a996-3bcb7f40b768

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/98zy9d4r5p6046j0b30xqwqqvszsbgn4-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8bq6xvbyhv829y7jzqj5iy9cdd8866w7-source
       Last 20 log lines:
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:10 --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:10 --:--:--     0
       > curl: (22) The requested URL returned error: 403
       >
       > trying https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   138  100   138    0     0     85      0  0:00:01  0:00:01 --:--:--    85
       > 100 11834  100 11834    0     0   5338      0  0:00:02  0:00:02 --:--:--     0
       > unpacking source archive /build/SRB5.0_linux64.zip
       > [/build/SRB5.0_linux64.zip]
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /build/SRB5.0_linux64.zip or
       >         /build/SRB5.0_linux64.zip.zip, and cannot find /build/SRB5.0_linux64.zip.ZIP, period.
       > do not know how to unpack source archive /build/SRB5.0_linux64.zip
       For full logs, run:
         nix log /nix/store/98zy9d4r5p6046j0b30xqwqqvszsbgn4-source.drv
error: build of resolved derivation '/nix/store/98zy9d4r5p6046j0b30xqwqqvszsbgn4-source.drv' failed
error: Cannot build '/nix/store/vd8af43lvmxmqsdr2sx21sq38qyw8zb2-intel-ocl-5.0-63503.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rqf6a6dlgirv1ni2dr1mvb443gh0s1yf-intel-ocl-5.0-63503
```
### Additional context

_No response_

### System metadata

Not applicable

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463471
