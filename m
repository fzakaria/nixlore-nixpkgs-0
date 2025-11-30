From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.quaternion: 2.4.0 -> 2.4.1
Date: Sun, 30 Nov 2025 04:57:16 +0000
Message-ID: <466446.r3520937973@nixpkgs.nixlore.dev>
In-Reply-To: <466446@nixpkgs.nixlore.dev>
References: <466446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466446#pullrequestreview-3520937973
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Testing functions in package 'quaternion':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..octave/octave_packages/quaternion-2.4.1/@quaternion/blkdiag.m  pass    1/1    [ 0.009s /  0.009s]
  ..re/octave/octave_packages/quaternion-2.4.1/@quaternion/diag.m  pass    2/2    [ 0.003s /  0.003s]
  ..re/octave/octave_packages/quaternion-2.4.1/@quaternion/diff.m  pass    2/2    [ 0.003s /  0.003s]
  ..are/octave/octave_packages/quaternion-2.4.1/@quaternion/end.m  pass    1/1    [ 0.003s /  0.003s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/eq.m  pass    1/1    [ 0.002s /  0.002s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/ge.m  pass    1/1    [ 0.002s /  0.002s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/gt.m  pass    1/1    [ 0.002s /  0.002s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/le.m  pass    1/1    [ 0.002s /  0.002s]
  ..are/octave/octave_packages/quaternion-2.4.1/@quaternion/log.m  pass    4/4    [ 0.005s /  0.015s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/lt.m  pass    1/1    [ 0.002s /  0.002s]
  ..e/octave/octave_packages/quaternion-2.4.1/@quaternion/ndims.m  pass    1/1    [ 0.002s /  0.002s]
  ..hare/octave/octave_packages/quaternion-2.4.1/@quaternion/ne.m  pass    1/1    [ 0.002s /  0.002s]
  ..e/octave/octave_packages/quaternion-2.4.1/@quaternion/numel.m  pass    1/1    [ 0.002s /  0.002s]
  ..3.0-env/share/octave/octave_packages/quaternion-2.4.1/q2rot.m  pass    1/1    [ 0.004s /  0.004s]
  ..3.0-env/share/octave/octave_packages/quaternion-2.4.1/rot2q.m  pass    2/2    [ 0.004s /  0.004s]
  ...0-env/share/octave/octave_packages/quaternion-2.4.1/rotm2q.m  pass    2/2    [ 0.006s /  0.006s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   0.1s /    0.1s]
Summary:

  PASS                               23
  FAIL                                0

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

60 (of 76) .m files have no tests.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
