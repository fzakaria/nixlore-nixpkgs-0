From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.22.1 -> 1.23.1; htslib: 1.22 -> 1.23.1; bcftools: 1.22 -> 1.23.1
Date: Sat, 24 Oct 2026 14:21:28 +0000
Message-ID: <514848.c6385326978@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848#issuecomment-6385326978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514848`
Commit: `1424afc4dd0f2843bf16b2d672811d197267a785`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- tebreak

  ❌ 5 packages failed to build:

- python313Packages.cyvcf2
- python314Packages.cyvcf2
- hap-py
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- vep

  ✅ 20 packages built:

- htslib
- delly
- angsd
- bcftools
- python313Packages.pysam
- python313Packages.pywfa
- python314Packages.pysam
- samtools
- mosdepth
- python313Packages.htseq
- python314Packages.htseq
- python314Packages.pybedtools
- python313Packages.pybedtools
- python314Packages.pywfa
- tiddit
- octopus-caller
- deeptools
- salmon
- python313Packages.cnvkit
- python314Packages.cnvkit

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- python313Packages.cyvcf2
- python314Packages.cyvcf2
- vep

  ✅ 18 packages built:

- angsd
- bcftools
- htslib
- delly
- python313Packages.pysam
- python313Packages.pywfa
- python314Packages.pysam
- python314Packages.pywfa
- samtools
- python314Packages.htseq
- mosdepth
- python313Packages.htseq
- python313Packages.pybedtools
- python314Packages.pybedtools
- salmon
- deeptools
- python314Packages.cnvkit
- python313Packages.cnvkit

---
### `aarch64-darwin`

  ❌ 20 packages failed to build:

- angsd
- bcftools
- htslib
- delly
- samtools
- python314Packages.cyvcf2
- python313Packages.pysam
- python313Packages.pybedtools
- python313Packages.cyvcf2
- python313Packages.htseq
- python313Packages.pywfa
- python314Packages.pysam
- python313Packages.cnvkit
- deeptools
- python314Packages.pybedtools
- salmon
- python314Packages.pywfa
- python314Packages.htseq
- python314Packages.cnvkit
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)

  ✅ 1 package built:

- grenedalf

---

Error logs: `x86_64-linux`

python313Packages.cyvcf2
<pre>                #if i != 3: continue
                obs = [v.num_hom_ref, v.num_het, v.num_unknown, v.num_hom_alt]
                assert obs == exp_num[i], (&quot;error with num_*&quot;)

                a = v.genotype.array()[0] # only 0&#x27;th item
                print(&quot;i:&quot;, i, &quot; a:&quot;, v.genotype.array()[0], &quot; exp:&quot;, exp_array[i])
&gt;               assert (a == exp_array[i]).all(), &quot; error with array&quot;
E               AssertionError:  error with array
E               assert np.False_
E                +  where np.False_ = &lt;built-in method all of numpy.ndarray object at 0x7fffe910e670&gt;()
E                +    where &lt;built-in method all of numpy.ndarray object at 0x7fffe910e670&gt; = array([-1,  1], dtype=int16) == [-1, 0]
E
E                     Use -v to get more diff.all

cyvcf2/tests/test_reader.py:1348: AssertionError
----------------------------- Captured stdout call -----------------------------
i: 0  a: [-1  1]  exp: [-1, 0]
=========================== short test summary info ============================
FAILED cyvcf2/tests/test_reader.py::test_genotypes - AssertionError:  error with array
======================== 1 failed, 118 passed in 0.51s =========================</pre>

python314Packages.cyvcf2
<pre>                #if i != 3: continue
                obs = [v.num_hom_ref, v.num_het, v.num_unknown, v.num_hom_alt]
                assert obs == exp_num[i], (&quot;error with num_*&quot;)

                a = v.genotype.array()[0] # only 0&#x27;th item
                print(&quot;i:&quot;, i, &quot; a:&quot;, v.genotype.array()[0], &quot; exp:&quot;, exp_array[i])
&gt;               assert (a == exp_array[i]).all(), &quot; error with array&quot;
E               AssertionError:  error with array
E               assert np.False_
E                +  where np.False_ = &lt;built-in method all of numpy.ndarray object at 0x7fffe8c4bab0&gt;()
E                +    where &lt;built-in method all of numpy.ndarray object at 0x7fffe8c4bab0&gt; = array([-1,  1], dtype=int16) == [-1, 0]
E
E                     Use -v to get more diff.all

cyvcf2/tests/test_reader.py:1348: AssertionError
----------------------------- Captured stdout call -----------------------------
i: 0  a: [-1  1]  exp: [-1, 0]
=========================== short test summary info ============================
FAILED cyvcf2/tests/test_reader.py::test_genotypes - AssertionError:  error with array
======================== 1 failed, 118 passed in 0.51s =========================</pre>

perlPackages.BioDBHTS
<pre>t/08bamwrite.t ... 1/22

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
Files=11, Tests=979,  5 wallclock secs ( 0.08 usr  0.03 sys +  3.60 cusr  0.65 csys =  4.36 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

---

Error logs: `aarch64-linux`

perlPackages.BioDBHTS
<pre>#          $got-&gt;[0] = &#x27;3&#x27;
#     $expected-&gt;[0] = &#x27;2&#x27;
# Looks like you failed 14 tests of 177.
t/05vcf.t ........ Dubious, test returned 14 (wstat 3584, 0xe00)
Failed 14/177 subtests
t/06kseq.t ....... ok
t/07cramwrite.t .. ok
t/08bamwrite.t ... ok
t/09sam.t ........ ok
t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979,  7 wallclock secs ( 0.16 usr  0.06 sys +  4.54 cusr  1.61 csys =  6.37 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.cyvcf2
<pre>                #if i != 3: continue
                obs = [v.num_hom_ref, v.num_het, v.num_unknown, v.num_hom_alt]
                assert obs == exp_num[i], (&quot;error with num_*&quot;)

                a = v.genotype.array()[0] # only 0&#x27;th item
                print(&quot;i:&quot;, i, &quot; a:&quot;, v.genotype.array()[0], &quot; exp:&quot;, exp_array[i])
&gt;               assert (a == exp_array[i]).all(), &quot; error with array&quot;
E               AssertionError:  error with array
E               assert np.False_
E                +  where np.False_ = &lt;built-in method all of numpy.ndarray object at 0xffffef616a90&gt;()
E                +    where &lt;built-in method all of numpy.ndarray object at 0xffffef616a90&gt; = array([-1,  1], dtype=int16) == [-1, 0]
E
E                     Use -v to get more diff.all

cyvcf2/tests/test_reader.py:1348: AssertionError
----------------------------- Captured stdout call -----------------------------
i: 0  a: [-1  1]  exp: [-1, 0]
=========================== short test summary info ============================
FAILED cyvcf2/tests/test_reader.py::test_genotypes - AssertionError:  error with array
======================== 1 failed, 118 passed in 1.09s =========================</pre>

python314Packages.cyvcf2
<pre>                #if i != 3: continue
                obs = [v.num_hom_ref, v.num_het, v.num_unknown, v.num_hom_alt]
                assert obs == exp_num[i], (&quot;error with num_*&quot;)

                a = v.genotype.array()[0] # only 0&#x27;th item
                print(&quot;i:&quot;, i, &quot; a:&quot;, v.genotype.array()[0], &quot; exp:&quot;, exp_array[i])
&gt;               assert (a == exp_array[i]).all(), &quot; error with array&quot;
E               AssertionError:  error with array
E               assert np.False_
E                +  where np.False_ = &lt;built-in method all of numpy.ndarray object at 0xffffef13fe70&gt;()
E                +    where &lt;built-in method all of numpy.ndarray object at 0xffffef13fe70&gt; = array([-1,  1], dtype=int16) == [-1, 0]
E
E                     Use -v to get more diff.all

cyvcf2/tests/test_reader.py:1348: AssertionError
----------------------------- Captured stdout call -----------------------------
i: 0  a: [-1  1]  exp: [-1, 0]
=========================== short test summary info ============================
FAILED cyvcf2/tests/test_reader.py::test_genotypes - AssertionError:  error with array
======================== 1 failed, 118 passed in 1.35s =========================</pre>

---

htslib
<pre>[W::cram_get_ref] See https://www.htslib.org/doc/reference_seqs.html for further suggestions
[E::cram_decode_slice] Unable to fetch reference CHROMOSOME_I:2-102
[E::cram_next_slice] Failure to decode slice
Error parsing input.
FAILED

  ./compare_sam.pl --nomd ref_cache/ce_m5.sam ref_cache/ce_m5.sam.tmp.cram.3.sam
FAILED
EOF on ref_cache/ce_m5.sam

.. failed ...

Number of tests:
    total   .. 357
    passed  .. 356
    failed  .. 1

make: *** [Makefile:706: check] Error 1</pre>
