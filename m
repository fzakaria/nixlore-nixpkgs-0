From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.22.1 -> 1.23.1; htslib: 1.22 -> 1.23.1; bcftools: 1.22 -> 1.23.1
Date: Wed, 29 Apr 2026 21:49:21 +0000
Message-ID: <514848.c4347791651@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848#issuecomment-4347791651
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514848`
Commit: [`b9decd41de4a8ce29b4e9037e700c394ccd80981`](https://github.com/NixOS/nixpkgs/commit/b9decd41de4a8ce29b4e9037e700c394ccd80981) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9decd41de4a8ce29b4e9037e700c394ccd80981..pull/514848/head))
Merge: [`c7d759a2dea3fd4e5b35f13b6c47de4ffc3f20cb`](https://github.com/NixOS/nixpkgs/commit/c7d759a2dea3fd4e5b35f13b6c47de4ffc3f20cb)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25132448863

---
### `x86_64-linux`

  :x: 29 packages failed to build:

- bcftools
- deeptools
- deeptools.dist
- hap-py
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- tiddit
- tiddit.dist
- vep

  :white_check_mark: 7 packages built:

- angsd
- delly
- htslib
- mosdepth
- octopus-caller
- salmon
- samtools

---

Error logs: `x86_64-linux`

bcftools
<pre>
test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/J5zB1XIXhw/merge.4.b.bcf  | grep -v ^##bcftools_
.. ok

test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/J5zB1XIXhw/split-vep.2.vcf.gz  -- --hide &#x27;INFO,URL&#x27; | grep -v ^##bcftools_
.. ok

test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/J5zB1XIXhw/split-vep.2.bcf  -- --hide &#x27;INFO,URL&#x27; | grep -v ^##bcftools_
.. ok

Number of tests:
    total   .. 2344
    passed  .. 2329
    failed  .. 15

make: *** [Makefile:325: test-plugins] Error 1</pre>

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
Files=11, Tests=979, 19 wallclock secs ( 0.13 usr  0.07 sys +  7.67 cusr  2.17 csys = 10.04 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/lhqzvcaz3mi6097qdnj6srp2kb4dv8cn-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 to #!/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12
wrapping `/nix/store/346bc6zy402hz8djdy79h95xqfkhf450-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/8lpl8iaa1zq24h3446434wf1nx0lmxm9-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14 to #!/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3
wrapping `/nix/store/9jmj89f09cc3w0dw04bnc51qn40ph9ki-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- bcftools
- deeptools
- deeptools.dist
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- vep

  :white_check_mark: 6 packages built:

- angsd
- delly
- htslib
- mosdepth
- salmon
- samtools

---

Error logs: `aarch64-linux`

bcftools
<pre>
test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/S6tPFwKH86/merge.4.b.bcf  | grep -v ^##bcftools_
.. ok

test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/S6tPFwKH86/split-vep.2.vcf.gz  -- --hide &#x27;INFO,URL&#x27; | grep -v ^##bcftools_
.. ok

test_vcf_plugin:
	export BCFTOOLS_PLUGINS=/build/source/plugins; /build/source/bcftools +vcf2table /build/S6tPFwKH86/split-vep.2.bcf  -- --hide &#x27;INFO,URL&#x27; | grep -v ^##bcftools_
.. ok

Number of tests:
    total   .. 2344
    passed  .. 2329
    failed  .. 15

make: *** [Makefile:325: test-plugins] Error 1</pre>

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
Files=11, Tests=979, 10 wallclock secs ( 0.08 usr  0.04 sys +  3.86 cusr  0.95 csys =  4.93 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/fy3arc0dyqsfckqjdlzm7i4qc6j1spmp-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 to #!/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12
wrapping `/nix/store/idcny3x3ijaa36qllkap248ng2ndkj0f-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/ysm9lrbdck0dn334z9m5zxx6rxzkvhhd-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/bin/python3.14 to #!/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3
wrapping `/nix/store/hypgw69mp6pqib2v99vqya0mwgfjc2m5-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 31 packages failed to build:

- angsd
- bcftools
- delly
- htslib
- octopus-caller
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools
- tiddit
- tiddit.dist

---

Error logs: `x86_64-darwin`

htslib
<pre>run_annot_tsv:
	cat /nix/build/nix-8667-2320849996/htslib-1.23.1/test/annot-tsv/dst.14.txt | /nix/build/nix-8667-2320849996/htslib-1.23.1/annot-tsv -c 1,2,3 -C 01:01 -s /nix/build/nix-8667-2320849996/htslib-1.23.1/test/annot-tsv/src.14.txt
.. ok

run_annot_tsv:
	cat /nix/build/nix-8667-2320849996/htslib-1.23.1/test/annot-tsv/src.14.txt | /nix/build/nix-8667-2320849996/htslib-1.23.1/annot-tsv -c 1,2,3 -C 01:01 -t /nix/build/nix-8667-2320849996/htslib-1.23.1/test/annot-tsv/dst.14.txt
.. ok

ref-cache:
Couldn&#x27;t get two free ports

.. failed ...

Number of tests:
    total   .. 357
    passed  .. 356
    failed  .. 1

make: *** [Makefile:706: check] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 30 packages failed to build:

- angsd
- bcftools
- deeptools
- deeptools.dist
- delly
- htslib
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools

---

Error logs: `aarch64-darwin`

htslib
<pre>run_annot_tsv:
	cat /nix/build/nix-10815-2111475108/htslib-1.23.1/test/annot-tsv/dst.14.txt | /nix/build/nix-10815-2111475108/htslib-1.23.1/annot-tsv -c 1,2,3 -C 01:01 -s /nix/build/nix-10815-2111475108/htslib-1.23.1/test/annot-tsv/src.14.txt
.. ok

run_annot_tsv:
	cat /nix/build/nix-10815-2111475108/htslib-1.23.1/test/annot-tsv/src.14.txt | /nix/build/nix-10815-2111475108/htslib-1.23.1/annot-tsv -c 1,2,3 -C 01:01 -t /nix/build/nix-10815-2111475108/htslib-1.23.1/test/annot-tsv/dst.14.txt
.. ok

ref-cache:
Couldn&#x27;t get two free ports

.. failed ...

Number of tests:
    total   .. 357
    passed  .. 356
    failed  .. 1

make: *** [Makefile:706: check] Error 1</pre>
