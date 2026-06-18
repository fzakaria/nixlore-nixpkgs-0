From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.pkgs.optim: 1.6.2 -> 1.6.3, unbreak
Date: Thu, 18 Jun 2026 00:40:38 +0000
Message-ID: <532589.r4520660964@nixpkgs.nixlore.dev>
In-Reply-To: <532589@nixpkgs.nixlore.dev>
References: <532589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532589#pullrequestreview-4520660964
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just tested the built-in test suite and it passes too.

```
octave> pkg test optim
Testing functions in package 'optim':

Integrated test scripts:
                                                                                  [ CPU    |  CLOCK ]
  ../share/octave/octave_packages/optim-1.6.3/__all_stat_opts__.m  pass    1/1    [ 0.015s |  0.015s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/de_min.m  pass    1/1    [ 0.066s |  0.066s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/fmincon.m  pass    6/6    [ 0.508s |  0.513s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/jacobs.m  pass    9/9    [ 0.023s |  0.023s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/linprog.m  pass    3/3    [ 0.013s |  0.013s]
  ...0-env/share/octave/octave_packages/optim-1.6.3/lsqcurvefit.m  pass    2/2    [ 0.050s |  0.050s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/lsqlin.m  pass    2/2    [ 0.021s |  0.021s]
  ...3.0-env/share/octave/octave_packages/optim-1.6.3/lsqnonlin.m  pass    2/2    [ 0.037s |  0.037s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/nlinfit.m  pass    1/1    [ 0.019s |  0.019s]
  ..nv/share/octave/octave_packages/optim-1.6.3/nonlin_curvefit.m  pass    1/1    [ 0.045s |  0.045s]
  ..3.0-env/share/octave/octave_packages/optim-1.6.3/nonlin_min.m  pass    3/3    [ 0.108s |  0.108s]
  ..nv/share/octave/octave_packages/optim-1.6.3/nonlin_residmin.m  pass    4/4    [ 0.080s |  0.084s]
  ..1.3.0-env/share/octave/octave_packages/optim-1.6.3/polyconf.m  pass    1/1    [ 0.025s |  0.025s]
  ..1.3.0-env/share/octave/octave_packages/optim-1.6.3/quadprog.m  pass    1/1    [ 0.015s |  0.015s]
  ..-env/share/octave/octave_packages/optim-1.6.3/residmin_stat.m  pass    4/4    [ 0.030s |  0.031s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/statget.m  pass    9/9    [ 0.018s |  0.018s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/statset.m  pass    5/5    [ 0.025s |  0.025s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/vfzero.m  pass    2/2    [ 0.020s |  0.020s]

Fixed test scripts:

                                                        total time (CPU | CLOCK)  [   1.3s |    1.4s]
Summary:

  PASS                               57
  FAIL                                0

See the file .cache/nixpkgs-review/pr-532589/fntests.log for additional details.

41 (of 59) .m files have no tests.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
