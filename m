From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Mon, 21 Sep 2026 15:53:25 +0000
Message-ID: <558201.r5268765259@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#pullrequestreview-5268765259
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Failure Summary:

  ..ave/octave_packages/statistics-1.9.3/Regression/LinearModel.m  pass  377/378
                                                                   FAIL    1

Summary:

  PASS                            18609
  FAIL                                1

See the file fntests.log for additional details.

0 (of 599) .m files have no tests.
```

I have opened an issue upstream to fix this last one. https://github.com/gnu-octave/statistics/issues/506
