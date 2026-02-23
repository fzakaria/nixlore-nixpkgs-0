From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.0 -> 1.8.2
Date: Mon, 23 Feb 2026 02:43:36 +0000
Message-ID: <490110.r3838868078@nixpkgs.nixlore.dev>
In-Reply-To: <490110@nixpkgs.nixlore.dev>
References: <490110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490110#pullrequestreview-3838868078
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Summary:

  PASS                            10592
  FAIL                              908

0 (of 452) .m files have no tests.
```
All failures appear to be caused by Octave itself not implementing the necessary functionality.
```
$ cat fntests.log | grep -A6 failed

--
!!!!! test failed
'iscategorical' undefined near line 80, column 7

The ‘iscategorical’ function is not yet implemented in Octave.

Please read <https://www.octave.org/missing.html> to learn how you can
contribute missing functionality.
--
!!!!! test failed
'iscategorical' undefined near line 80, column 7

The ‘iscategorical’ function is not yet implemented in Octave.

Please read <https://www.octave.org/missing.html> to learn how you can
contribute missing functionality.
```
Upstream (Octave) needs to implement these functions.

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
