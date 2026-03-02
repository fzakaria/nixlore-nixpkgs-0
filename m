From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_[Backport_release-25.11]_transmission=5F4:_4.0.?= =?utf-8?q?6_=E2=86=92_4.1.0?=
Date: Mon, 02 Mar 2026 12:23:45 +0000
Message-ID: <490130.c3984066284@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130#issuecomment-3984066284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
/nix/var/nix/builds/nix-59008-4284521805/source/third-party/googletest/googletest/include/gtest/gtest.h:52:10: error: 'cstddef' file not found [clang-diagnostic-error]
   52 | #include <cstddef>
      |          ^~~~~~~~~
1 error generated.
```
```
/nix/var/nix/builds/nix-12137-3832006753/source/third-party/googletest/googletest/src/gtest_main.cc:30:10: error: 'cstdio' file not found [clang-diagnostic-error]
   30 | #include <cstdio>
      |          ^~~~~~~~
1 error generated.
```
