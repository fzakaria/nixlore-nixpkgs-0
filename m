From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_remove_withVendoredCACert;_2.3.0-rolling-2?= =?utf-8?q?026-11-05_=E2=86=92_2.3.0-rolling-2026-11-06?=
Date: Fri, 06 Nov 2026 15:54:42 +0000
Message-ID: <583917.r5802894882@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917#pullrequestreview-5802894882
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] FOD hashes match
- [x] Git rev is part of the upstream main repo and not a fork
- [x] builds 
- [ ] runs post-build
- [x] nixosTests.h2o

Unable to get it to run post-build, complains about 
```
could not open configuration file /nix/store/xzna4xrd87mbr5b838zvjz3cwfi123d8-h2o-2.3.0-rolling-2026-11-06/etc/h2o.conf: No such file or directory
```
is this expected? My guess is yes since the tests pass fine.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
