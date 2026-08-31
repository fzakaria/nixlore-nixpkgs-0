From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Mon, 31 Aug 2026 02:36:33 +0000
Message-ID: <558201.r5062720365@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#pullrequestreview-5062720365
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Failure Summary:

  ..ave/octave_packages/statistics-1.9.1/Regression/LinearModel.m  pass  377/378
                                                                   FAIL    1
  ..ve/octave_packages/statistics-1.9.1/Regression/fitlmematrix.m  pass   17/18
                                                                   FAIL    1
  ..kages/statistics-1.9.1/Supervised_Learning/RegressionLinear.m  pass   47/48
                                                                   FAIL    1

Summary:

  PASS                            16758
  FAIL                                3

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

0 (of 566) .m files have no tests.
```
We should wait until all upstream issues are resolved.
