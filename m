From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Wed, 04 Nov 2026 22:28:01 +0000
Message-ID: <558201.r5776791139@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#pullrequestreview-5776791139
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Failure Summary:

  ../octave_packages/statistics-2.1.1/Regression/NonLinearModel.m  pass   20/21
                                                                   FAIL    1
  .._packages/statistics-2.1.1/Regression/RepeatedMeasuresModel.m  pass  149/153
                                                                   FAIL    4
  ..e/octave/octave_packages/statistics-2.1.1/Regression/fitglm.m  pass   10/11
                                                                   FAIL    1
  ..e/octave/octave_packages/statistics-2.1.1/Regression/fitnlm.m  pass   11/12
                                                                   FAIL    1

Summary:

  PASS                            21824
  FAIL                                7

See the file fntests.log for additional details.

0 (of 637) .m files have no tests.
```
