From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.22.1 -> 1.23.1; htslib: 1.22 -> 1.23.1; bcftools: 1.22 -> 1.23.1
Date: Fri, 03 Jul 2026 20:28:15 +0000
Message-ID: <514848.c4879179440@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848#issuecomment-4879179440
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514848`
Commit: `1424afc4dd0f2843bf16b2d672811d197267a785`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tebreak

  :x: 2 packages failed to build:

- perl5Packages.BioDBHTS
- vep

  :white_check_mark: 19 packages built:

- angsd
- bcftools
- deeptools
- delly
- hap-py
- htslib
- mosdepth
- octopus-caller
- python313Packages.cnvkit
- python313Packages.htseq
- python313Packages.pysam
- python313Packages.pywfa
- python314Packages.cnvkit
- python314Packages.htseq
- python314Packages.pysam
- python314Packages.pywfa
- salmon
- samtools
- tiddit

---

perl5Packages.BioDBHTS
<pre>t/08bamwrite.t ... 17/22

t/08bamwrite.t ... ok
t/09sam.t ........
t/09sam.t ........ 1/?

t/09sam.t ........ ok
t/10leak.t .......

t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979, 43 wallclock secs ( 0.15 usr  0.07 sys +  8.38 cusr  1.81 csys = 10.41 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>
