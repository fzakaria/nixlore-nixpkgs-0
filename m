From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.watchdog: 6.0.0 -> 7.0.0"
Date: Mon, 09 Nov 2026 10:39:08 +0000
Message-ID: <584717.c6737946454@nixpkgs.nixlore.dev>
In-Reply-To: <584717@nixpkgs.nixlore.dev>
References: <584717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584717#issuecomment-6737946454
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst what did fail for you? It did build for me without issues :eyes: 

```
============================= test session starts ==============================
platform linux -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0
rootdir: /build/watchdog_gevent-0.2.1
configfile: setup.cfg
testpaths: tests
collected 1 item                                                               

tests/test_observer.py .                                                 [100%]

============================== 1 passed in 1.04s ===============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/cky9imdhr1dsf34cqrh9l340i67jlwpd-python3.14-watchdog-gevent-0.2.1
```
