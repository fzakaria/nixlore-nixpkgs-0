From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onnxruntime: 1.22.0 -> 1.22.2
Date: Mon, 01 Sep 2025 21:29:07 +0000
Message-ID: <437307.c3243278230@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307#issuecomment-3243278230
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onnxruntime` fails for me with

```
        > 86% tests passed, 1 tests failed out of 7
┃        >
┃        > Total Test time (real) =   8.32 sec
┃        >
┃        > The following tests FAILED:
┃        >        1 - onnxruntime_test_all (ILLEGAL)
┃        > Errors while running CTest
┃        > make: *** [Makefile:71: test] Error 8
```
