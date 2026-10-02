From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.optim: Fix build
Date: Fri, 02 Oct 2026 21:43:41 +0000
Message-ID: <569594.c5961950960@nixpkgs.nixlore.dev>
In-Reply-To: <569594@nixpkgs.nixlore.dev>
References: <569594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569594#issuecomment-5961950960
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Integrated test scripts:
                                                                                  [ CPU    |  CLOCK ]
  ../share/octave/octave_packages/optim-1.6.3/__all_stat_opts__.m  pass    1/1    [ 0.011s |  0.011s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/de_min.m  pass    1/1    [ 0.061s |  0.061s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/fmincon.m  pass    6/6    [ 0.484s |  0.484s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/jacobs.m  pass    9/9    [ 0.018s |  0.018s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/linprog.m  pass    3/3    [ 0.010s |  0.010s]
  ...0-env/share/octave/octave_packages/optim-1.6.3/lsqcurvefit.m  pass    2/2    [ 0.047s |  0.047s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/lsqlin.m  pass    2/2    [ 0.016s |  0.016s]
  ...3.0-env/share/octave/octave_packages/optim-1.6.3/lsqnonlin.m  pass    2/2    [ 0.034s |  0.034s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/nlinfit.m  pass    1/1    [ 0.017s |  0.017s]
  ..nv/share/octave/octave_packages/optim-1.6.3/nonlin_curvefit.m  pass    1/1    [ 0.042s |  0.042s]
  ..3.0-env/share/octave/octave_packages/optim-1.6.3/nonlin_min.m  pass    3/3    [ 0.101s |  0.101s]
  ..nv/share/octave/octave_packages/optim-1.6.3/nonlin_residmin.m  pass    4/4    [ 0.072s |  0.072s]
  ..1.3.0-env/share/octave/octave_packages/optim-1.6.3/polyconf.m  pass    1/1    [ 0.023s |  0.023s]
  ..1.3.0-env/share/octave/octave_packages/optim-1.6.3/quadprog.m  pass    1/1    [ 0.012s |  0.012s]
  ..-env/share/octave/octave_packages/optim-1.6.3/residmin_stat.m  pass    4/4    [ 0.026s |  0.026s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/statget.m  pass    9/9    [ 0.014s |  0.014s]
  ..11.3.0-env/share/octave/octave_packages/optim-1.6.3/statset.m  pass    5/5    [ 0.024s |  0.024s]
  ..-11.3.0-env/share/octave/octave_packages/optim-1.6.3/vfzero.m  pass    2/2    [ 0.018s |  0.018s]

Fixed test scripts:

                                                        total time (CPU | CLOCK)  [   1.3s |    1.3s]
Summary:

  PASS                               57
  FAIL                                0

See the file /build/fntests.log for additional details.

41 (of 59) .m files have no tests
```
