From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (2/4)
Date: Sun, 01 Nov 2026 23:36:07 +0000
Message-ID: <581956.c6565581216@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956#issuecomment-6565581216
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure logs of `cod`
```
  cod> 2026/11/01 23:20:37 Printing logs of failed test
  cod> --- FAIL: TestExampleConfiguration (0.07s)
  cod>     lib.go:176:
  cod>            Error Trace:    lib.go:176
  cod>                                                    lib.go:153
  cod>                                                    example_configuration_test.go:30
  cod>            Error:          Received unexpected error:
  cod>                            "cod example-config --create" error: exit status 1; output: "cod: error: user: unknown userid 56931\n"
  cod>            Test:           TestExampleConfiguration
  cod>     lib.go:204:
  cod>            Error Trace:    lib.go:204
  cod>                                                    panic.go:694
  cod>                                                    testing.go:1022
  cod>                                                    lib.go:176
  cod>                                                    lib.go:153
  cod>                                                    example_configuration_test.go:30
  cod>            Error:          Received unexpected error:
  cod>                            open /tmp/cod-test-473630082/wd/test-data/TestExampleConfiguration/data/cod/log: no such file or directory
  cod>            Test:           TestExampleConfiguration
  cod> 2026/11/01 23:20:37 Printing logs of failed test
  cod> --- FAIL: TestLearn (0.03s)
  cod>     lib.go:176:
  cod>            Error Trace:    lib.go:176
  cod>                                                    lib.go:153
  cod>                                                    learn_test.go:37
  cod>            Error:          Received unexpected error:
  cod>                            "cod init 24099 bash" error: exit status 1; output: "cod: error: user: unknown userid 56931\n"
  cod>            Test:           TestLearn
```
Hm. Works on my Mac, but not in GHA
