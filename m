From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.fuzzy-logic-toolkit: 0.6.1 -> 0.6.2
Date: Sat, 17 Jan 2026 00:04:36 +0000
Message-ID: <480835.r3673193892@nixpkgs.nixlore.dev>
In-Reply-To: <480835@nixpkgs.nixlore.dev>
References: <480835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480835#pullrequestreview-3673193892
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All built-in tests pass.
```
Testing functions in package 'fuzzy-logic-toolkit':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..hare/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/addmf.m  pass   14/14   [ 0.067s /  0.067s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/addrule.m  pass    6/6    [ 0.032s /  0.032s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/addvar.m  pass   10/10   [ 0.038s /  0.038s]
  ..octave_packages/fuzzy-logic-toolkit-0.6.2/algebraic_product.m  pass   10/10   [ 0.014s /  0.014s]
  ..ave/octave_packages/fuzzy-logic-toolkit-0.6.2/algebraic_sum.m  pass   10/10   [ 0.014s /  0.014s]
  ..ctave_packages/fuzzy-logic-toolkit-0.6.2/bounded_difference.m  pass   10/10   [ 0.014s /  0.014s]
  ..ctave/octave_packages/fuzzy-logic-toolkit-0.6.2/bounded_sum.m  pass   10/10   [ 0.014s /  0.014s]
  ..octave_packages/fuzzy-logic-toolkit-0.6.2/cubic_approx_demo.m  pass    1/1    [ 0.079s /  0.079s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/defuzz.m  pass   21/21   [ 0.036s /  0.036s]
  ..e/octave_packages/fuzzy-logic-toolkit-0.6.2/drastic_product.m  pass   10/10   [ 0.017s /  0.017s]
  ..ctave/octave_packages/fuzzy-logic-toolkit-0.6.2/drastic_sum.m  pass   10/10   [ 0.017s /  0.017s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/dsigmf.m  pass   11/11   [ 0.018s /  0.018s]
  ../octave_packages/fuzzy-logic-toolkit-0.6.2/einstein_product.m  pass   10/10   [ 0.017s /  0.017s]
  ..tave/octave_packages/fuzzy-logic-toolkit-0.6.2/einstein_sum.m  pass   10/10   [ 0.016s /  0.016s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/evalfis.m  pass    7/7    [ 0.102s /  0.102s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/evalmf.m  pass    9/9    [ 0.014s /  0.014s]
  ../share/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/fcm.m  pass    6/6    [ 0.015s /  0.015s]
  ..e/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/gauss2mf.m  pass   11/11   [ 0.017s /  0.017s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/gaussmf.m  pass   11/11   [ 0.017s /  0.017s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/gbellmf.m  pass   11/11   [ 0.018s /  0.018s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/gensurf.m  pass    7/7    [ 0.053s /  0.053s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/getfis.m  pass    8/8    [ 0.050s /  0.050s]
  ../octave_packages/fuzzy-logic-toolkit-0.6.2/gustafson_kessel.m  pass    7/7    [ 0.016s /  0.016s]
  ../octave_packages/fuzzy-logic-toolkit-0.6.2/hamacher_product.m  pass   10/10   [ 0.016s /  0.016s]
  ..tave/octave_packages/fuzzy-logic-toolkit-0.6.2/hamacher_sum.m  pass   10/10   [ 0.016s /  0.016s]
  ..ave_packages/fuzzy-logic-toolkit-0.6.2/heart_disease_demo_1.m  pass    1/1    [ 0.052s /  0.052s]
  ..ave_packages/fuzzy-logic-toolkit-0.6.2/heart_disease_demo_2.m  pass    1/1    [ 0.070s /  0.070s]
  ..ackages/fuzzy-logic-toolkit-0.6.2/investment_portfolio_demo.m  pass    1/1    [ 0.204s /  0.204s]
  ..e/octave_packages/fuzzy-logic-toolkit-0.6.2/linear_tip_demo.m  pass    1/1    [ 0.038s /  0.038s]
  ../octave_packages/fuzzy-logic-toolkit-0.6.2/mamdani_tip_demo.m  pass    1/1    [ 0.440s /  0.440s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/newfis.m  pass   18/18   [ 0.019s /  0.019s]
  ..e/octave_packages/fuzzy-logic-toolkit-0.6.2/partition_coeff.m  pass    3/3    [ 0.006s /  0.006s]
  ..octave_packages/fuzzy-logic-toolkit-0.6.2/partition_entropy.m  pass    5/5    [ 0.008s /  0.008s]
  ..share/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/pimf.m  pass   11/11   [ 0.017s /  0.017s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/plotmf.m  pass    9/9    [ 0.051s /  0.051s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/psigmf.m  pass   11/11   [ 0.017s /  0.017s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/readfis.m  pass    7/7    [ 0.040s /  0.040s]
  ..share/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/rmmf.m  pass   12/12   [ 0.039s /  0.039s]
  ..hare/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/rmvar.m  pass    8/8    [ 0.032s /  0.032s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/setfis.m  pass   14/14   [ 0.046s /  0.046s]
  ..re/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/showfis.m  pass    3/3    [ 0.010s /  0.010s]
  ..e/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/showrule.m  pass    8/8    [ 0.043s /  0.043s]
  ..hare/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/sigmf.m  pass   11/11   [ 0.017s /  0.017s]
  ../share/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/smf.m  pass   11/11   [ 0.017s /  0.017s]
  ..e/octave_packages/fuzzy-logic-toolkit-0.6.2/sugeno_tip_demo.m  pass    1/1    [ 0.083s /  0.083s]
  ..are/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/trapmf.m  pass   11/11   [ 0.019s /  0.019s]
  ..hare/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/trimf.m  pass   11/11   [ 0.019s /  0.019s]
  ..e/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/writefis.m  pass    5/5    [ 0.041s /  0.041s]
  ..ve/octave_packages/fuzzy-logic-toolkit-0.6.2/xie_beni_index.m  pass    7/7    [ 0.010s /  0.010s]
  ../share/octave/octave_packages/fuzzy-logic-toolkit-0.6.2/zmf.m  pass   11/11   [ 0.017s /  0.017s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   2.2s /    2.5s]
Summary:

  PASS                              422
  FAIL                                0

0 (of 50) .m files have no tests.
```
