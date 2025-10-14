From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libks: Enable tests, adopt by NGI team
Date: Tue, 14 Oct 2025 18:07:23 +0000
Message-ID: <451960.r3336884514@nixpkgs.nixlore.dev>
In-Reply-To: <451960@nixpkgs.nixlore.dev>
References: <451960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451960#pullrequestreview-3336884514
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build on aarch64-linux
```
# Looks like you failed 1 test of 6 run.

      Start 14: teststring
14/16 Test #14: teststring .......................   Passed    0.01 sec
      Start 15: testlog
15/16 Test #15: testlog ..........................   Passed    0.01 sec
      Start 16: testjson
16/16 Test #16: testjson .........................   Passed    0.01 sec

88% tests passed, 2 tests failed out of 16

Total Test time (real) =  22.25 sec

The following tests FAILED:
          5 - testthreadmutex (SEGFAULT)
         13 - testhttp (Failed)
Errors while running CTest
```
