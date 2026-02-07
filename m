From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.io: 2.7.0 -> 2.7.1
Date: Sat, 07 Feb 2026 04:14:57 +0000
Message-ID: <487833.r3766217533@nixpkgs.nixlore.dev>
In-Reply-To: <487833@nixpkgs.nixlore.dev>
References: <487833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487833#pullrequestreview-3766217533
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ cat test-logs/io-test.log
Testing functions in package 'io':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..packages/io-2.7.1/x86_64-pc-linux-gnu-api-v60/cell2csv.cc-tst  pass    2/2    [ 0.029s /  0.029s]
  .._packages/io-2.7.1/x86_64-pc-linux-gnu-api-v60/col2num.cc-tst  pass   12/12   [ 0.010s /  0.010s]
  ..packages/io-2.7.1/x86_64-pc-linux-gnu-api-v60/csv2cell.cc-tst  pass   18/18   [ 0.057s /  0.056s]
  .._packages/io-2.7.1/x86_64-pc-linux-gnu-api-v60/num2col.cc-tst  pass    3/3    [ 0.003s /  0.003s]
  ..0-env/share/octave/octave_packages/io-2.7.1/calccelladdress.m  pass    9/9    [ 0.010s /  0.010s]
  ..e-10.3.0-env/share/octave/octave_packages/io-2.7.1/fromJSON.m  pass  152/152  [ 1.007s /  1.006s]
  ..3.0-env/share/octave/octave_packages/io-2.7.1/read_namelist.m  pass    3/3    [ 0.024s /  0.024s]
  ..ave-10.3.0-env/share/octave/octave_packages/io-2.7.1/toJSON.m  pass   56/56   [ 0.114s /  0.095s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   1.4s /    1.5s]
Summary:

  PASS                              255
  FAIL                                0

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

34 (of 38) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /home/karljoad/Repos/nixpkgs/fntests.log).
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
