From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Sun, 31 May 2026 18:03:24 +0000
Message-ID: <513782.c4587588085@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-4587588085
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513782`
Commit: [`73e972e84e3d72459fba5c0290189e3eb1d43eb7`](https://github.com/NixOS/nixpkgs/commit/73e972e84e3d72459fba5c0290189e3eb1d43eb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73e972e84e3d72459fba5c0290189e3eb1d43eb7..pull/513782/head))
Merge: [`456b2ca6b83e119a3b64bf669b0b284b27ea9f0a`](https://github.com/NixOS/nixpkgs/commit/456b2ca6b83e119a3b64bf669b0b284b27ea9f0a)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/26719814396

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---

Error logs: `x86_64-linux`

free5gc-amf
<pre>ok  	github.com/free5gc/amf/internal/nas	0.126s
ok  	github.com/free5gc/amf/internal/nas/nas_security	0.058s
ok  	github.com/free5gc/amf/internal/ngap	0.232s
ok  	github.com/free5gc/amf/internal/util	0.044s
ok  	github.com/free5gc/amf/pkg/factory	0.063s
checkPhase completed in 2 minutes 4 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3
shrinking /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3...
patching script interpreter paths in /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-amf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/gd55qrsa4snhplnzw1ik6wspscas7zq0-free5gc-amf-1.4.3/bin/free5gc-amf was not found, or is not an executable</pre>

free5gc-ausf
<pre>Building subPackage ./pkg/service
buildPhase completed in 1 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/ausf/internal/util	0.029s
checkPhase completed in 1 minutes 22 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3
shrinking /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3...
patching script interpreter paths in /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-ausf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/rh9pqz59w4ic3czkl7hsqff74jqkn4ha-free5gc-ausf-1.4.3/bin/free5gc-ausf was not found, or is not an executable</pre>

free5gc-bsf
<pre>buildPhase completed in 2 minutes 14 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/bsf/internal/sbi/processor	0.150s
ok  	github.com/free5gc/bsf/pkg/service	0.598s
checkPhase completed in 1 minutes 41 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2
shrinking /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2/bin/cmd
checking for references to /build/ in /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2...
patching script interpreter paths in /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2
stripping (with command strip and flags -S -p) in  /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-bsf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/q4dwlyqmp155s3xslhpqjx1yv960ilik-free5gc-bsf-1.0.2/bin/free5gc-bsf was not found, or is not an executable</pre>

free5gc-chf
<pre>ok  	github.com/free5gc/chf/cdr/cdrConvert	0.018s
ok  	github.com/free5gc/chf/cdr/cdrFile	0.029s
ok  	github.com/free5gc/chf/internal/sbi/consumer	0.187s
ok  	github.com/free5gc/chf/internal/sbi/processor	0.052s
ok  	github.com/free5gc/chf/internal/util	0.045s
checkPhase completed in 2 minutes 16 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3
shrinking /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3/bin/cmd
checking for references to /build/ in /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3...
patching script interpreter paths in /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3
stripping (with command strip and flags -S -p) in  /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-chf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/55pwbkcfj0q3fqbx0m0k7zllprmp6a9i-free5gc-chf-1.2.3/bin/free5gc-chf was not found, or is not an executable</pre>

free5gc-n3iwf
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/n3iwf/internal/context	0.365s
ok  	github.com/free5gc/n3iwf/internal/ike	0.043s
ok  	github.com/free5gc/n3iwf/internal/ngap	0.052s
checkPhase completed in 1 minutes 29 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3
shrinking /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3/bin/cmd
checking for references to /build/ in /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3...
patching script interpreter paths in /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3
stripping (with command strip and flags -S -p) in  /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-n3iwf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/v5c0dafnyac641v9c28z377w9c0aq30c-free5gc-n3iwf-1.3.3/bin/free5gc-n3iwf was not found, or is not an executable</pre>

free5gc-nef
<pre>buildPhase completed in 1 minutes 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nef/internal/sbi/notifier	0.134s
ok  	github.com/free5gc/nef/internal/sbi/processor	0.122s
checkPhase completed in 1 minutes 3 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3
shrinking /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3/bin/cmd
checking for references to /build/ in /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3...
patching script interpreter paths in /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3
stripping (with command strip and flags -S -p) in  /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nef` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/0vblr1n9q62v4c1j3rblviq6cqin3kwa-free5gc-nef-1.2.3/bin/free5gc-nef was not found, or is not an executable</pre>

free5gc-nrf
<pre>Building subPackage ./pkg/service
buildPhase completed in 1 minutes 46 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nrf/internal/util	0.052s
checkPhase completed in 1 minutes 29 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3
shrinking /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3...
patching script interpreter paths in /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nrf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/0lfixz270i10jd6r4glgs395wid0jx0n-free5gc-nrf-1.4.3/bin/free5gc-nrf was not found, or is not an executable</pre>

free5gc-nssf
<pre>buildPhase completed in 1 minutes 42 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nssf/internal/sbi/processor	0.102s
ok  	github.com/free5gc/nssf/internal/util	0.124s
checkPhase completed in 1 minutes 24 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3
shrinking /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3...
patching script interpreter paths in /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nssf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/08c96yv393hazmabjfsfxhg4sdvgwgls-free5gc-nssf-1.4.3/bin/free5gc-nssf was not found, or is not an executable</pre>

free5gc-pcf
<pre>Building subPackage ./pkg/service
buildPhase completed in 2 minutes 17 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/pcf/internal/util	0.041s
checkPhase completed in 1 minutes 17 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3
shrinking /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3...
patching script interpreter paths in /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-pcf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/anv7pqn3f8alsaf69az8rj6lzw1l2x15-free5gc-pcf-1.4.3/bin/free5gc-pcf was not found, or is not an executable</pre>

free5gc-smf
<pre>ok  	github.com/free5gc/smf/internal/sbi/consumer	0.070s
ok  	github.com/free5gc/smf/internal/sbi/processor	0.444s
ok  	github.com/free5gc/smf/internal/util	0.019s
ok  	github.com/free5gc/smf/internal/util/oauth	0.057s
ok  	github.com/free5gc/smf/pkg/factory	0.030s
checkPhase completed in 2 minutes 15 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3
shrinking /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3...
patching script interpreter paths in /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-smf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/irdz9329pnks4fpb7l56vcrn66y0l9q1-free5gc-smf-1.4.3/bin/free5gc-smf was not found, or is not an executable</pre>

free5gc-tngf
<pre>Building subPackage ./pkg/service
buildPhase completed in 2 minutes 0 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/tngf/pkg/ike/message	0.019s
checkPhase completed in 1 minutes 17 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3
shrinking /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3/bin/cmd
checking for references to /build/ in /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3...
patching script interpreter paths in /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3
stripping (with command strip and flags -S -p) in  /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-tngf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/89wp0n3spj7w2q3bbh2l3sg0q8660g67-free5gc-tngf-1.1.3/bin/free5gc-tngf was not found, or is not an executable</pre>

free5gc-udm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/udm/internal/sbi/consumer	0.039s
ok  	github.com/free5gc/udm/internal/sbi/processor	0.055s
ok  	github.com/free5gc/udm/internal/util	0.035s
ok  	github.com/free5gc/udm/pkg/suci	0.021s
checkPhase completed in 1 minutes 9 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3
shrinking /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3...
patching script interpreter paths in /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-udm` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/bngipxs1ppvm9as0mk8fxb3zgy791mjk-free5gc-udm-1.4.3/bin/free5gc-udm was not found, or is not an executable</pre>

free5gc-udr
<pre>buildPhase completed in 2 minutes 1 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/udr/internal/sbi	0.017s
ok  	github.com/free5gc/udr/internal/util	0.009s
checkPhase completed in 1 minutes 2 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3
shrinking /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3...
patching script interpreter paths in /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-udr` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/yv8ksjn56mpbjjm7l43lmlairds2b7pk-free5gc-udr-1.4.3/bin/free5gc-udr was not found, or is not an executable</pre>

free5gc-upf
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./lib/utlt/logger
buildPhase completed in 1 minutes 0 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3
shrinking /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3/bin/logger
checking for references to /build/ in /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3...
patching script interpreter paths in /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3
stripping (with command strip and flags -S -p) in  /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-upf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/jna3xn1y67rbljjxm3mh7wyp2i7gb3f5-free5gc-upf-1.0.3/bin/free5gc-upf was not found, or is not an executable</pre>

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---

Error logs: `aarch64-linux`

free5gc-amf
<pre>ok  	github.com/free5gc/amf/internal/nas	0.034s
ok  	github.com/free5gc/amf/internal/nas/nas_security	0.041s
ok  	github.com/free5gc/amf/internal/ngap	0.198s
ok  	github.com/free5gc/amf/internal/util	0.052s
ok  	github.com/free5gc/amf/pkg/factory	0.017s
checkPhase completed in 1 minutes 17 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3
shrinking /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3...
patching script interpreter paths in /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-amf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/6zni1inh87rwj4zhi18pnpqyka0w5msr-free5gc-amf-1.4.3/bin/free5gc-amf was not found, or is not an executable</pre>

free5gc-ausf
<pre>Building subPackage ./pkg/service
buildPhase completed in 51 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/ausf/internal/util	0.055s
checkPhase completed in 52 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3
shrinking /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3...
patching script interpreter paths in /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-ausf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/3n01jdlkiv4cd5xn3xsd9gjdq5gr2r3x-free5gc-ausf-1.4.3/bin/free5gc-ausf was not found, or is not an executable</pre>

free5gc-bsf
<pre>buildPhase completed in 1 minutes 23 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/bsf/internal/sbi/processor	0.033s
ok  	github.com/free5gc/bsf/pkg/service	0.530s
checkPhase completed in 1 minutes 5 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2
shrinking /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2/bin/cmd
checking for references to /build/ in /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2...
patching script interpreter paths in /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2
stripping (with command strip and flags -S -p) in  /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-bsf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/19968hn86njg718998lxynblsjk49cfx-free5gc-bsf-1.0.2/bin/free5gc-bsf was not found, or is not an executable</pre>

free5gc-chf
<pre>ok  	github.com/free5gc/chf/cdr/cdrConvert	0.012s
ok  	github.com/free5gc/chf/cdr/cdrFile	0.003s
ok  	github.com/free5gc/chf/internal/sbi/consumer	0.152s
ok  	github.com/free5gc/chf/internal/sbi/processor	0.053s
ok  	github.com/free5gc/chf/internal/util	0.027s
checkPhase completed in 1 minutes 28 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3
shrinking /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3/bin/cmd
checking for references to /build/ in /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3...
patching script interpreter paths in /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3
stripping (with command strip and flags -S -p) in  /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-chf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/pxyg1hbyd3xisxxdg9wjb1a4v3qllbsx-free5gc-chf-1.2.3/bin/free5gc-chf was not found, or is not an executable</pre>

free5gc-n3iwf
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/n3iwf/internal/context	0.288s
ok  	github.com/free5gc/n3iwf/internal/ike	0.101s
ok  	github.com/free5gc/n3iwf/internal/ngap	0.039s
checkPhase completed in 54 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3
shrinking /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3/bin/cmd
checking for references to /build/ in /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3...
patching script interpreter paths in /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3
stripping (with command strip and flags -S -p) in  /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-n3iwf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/n4q6hpjr5yz4xgkm0xnbi38p3byz6r4l-free5gc-n3iwf-1.3.3/bin/free5gc-n3iwf was not found, or is not an executable</pre>

free5gc-nef
<pre>buildPhase completed in 1 minutes 5 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nef/internal/sbi/notifier	0.123s
ok  	github.com/free5gc/nef/internal/sbi/processor	0.110s
checkPhase completed in 49 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3
shrinking /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3/bin/cmd
checking for references to /build/ in /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3...
patching script interpreter paths in /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3
stripping (with command strip and flags -S -p) in  /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nef` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/81cfvd5jz8xhnk8v66spvrxxnjds372m-free5gc-nef-1.2.3/bin/free5gc-nef was not found, or is not an executable</pre>

free5gc-nrf
<pre>Building subPackage ./pkg/service
buildPhase completed in 1 minutes 7 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nrf/internal/util	0.059s
checkPhase completed in 1 minutes 0 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3
shrinking /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3...
patching script interpreter paths in /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nrf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/qnan044viyjryxql8pm34p95sms2s0cq-free5gc-nrf-1.4.3/bin/free5gc-nrf was not found, or is not an executable</pre>

free5gc-nssf
<pre>buildPhase completed in 1 minutes 3 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/nssf/internal/sbi/processor	0.077s
ok  	github.com/free5gc/nssf/internal/util	0.041s
checkPhase completed in 57 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3
shrinking /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3...
patching script interpreter paths in /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-nssf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/66nm1fim40jq41nrrhf9vbj0jl2q7w7z-free5gc-nssf-1.4.3/bin/free5gc-nssf was not found, or is not an executable</pre>

free5gc-pcf
<pre>Building subPackage ./pkg/service
buildPhase completed in 1 minutes 24 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/pcf/internal/util	0.020s
checkPhase completed in 47 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3
shrinking /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3...
patching script interpreter paths in /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-pcf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/5zzv835z4500amsz1amcqq4hnhvg737g-free5gc-pcf-1.4.3/bin/free5gc-pcf was not found, or is not an executable</pre>

free5gc-smf
<pre>ok  	github.com/free5gc/smf/internal/sbi/consumer	0.062s
ok  	github.com/free5gc/smf/internal/sbi/processor	0.353s
ok  	github.com/free5gc/smf/internal/util	0.053s
ok  	github.com/free5gc/smf/internal/util/oauth	0.020s
ok  	github.com/free5gc/smf/pkg/factory	0.028s
checkPhase completed in 1 minutes 36 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3
shrinking /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3...
patching script interpreter paths in /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-smf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/lyhn29sr287jnx1vzkghzad4vvbc2dhk-free5gc-smf-1.4.3/bin/free5gc-smf was not found, or is not an executable</pre>

free5gc-tngf
<pre>Building subPackage ./pkg/service
buildPhase completed in 1 minutes 17 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/tngf/pkg/ike/message	0.027s
checkPhase completed in 44 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3
shrinking /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3/bin/cmd
checking for references to /build/ in /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3...
patching script interpreter paths in /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3
stripping (with command strip and flags -S -p) in  /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-tngf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/m2amgq7gaw7x5nhh1ljydfn7nxb879ad-free5gc-tngf-1.1.3/bin/free5gc-tngf was not found, or is not an executable</pre>

free5gc-udm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/udm/internal/sbi/consumer	0.040s
ok  	github.com/free5gc/udm/internal/sbi/processor	0.022s
ok  	github.com/free5gc/udm/internal/util	0.020s
ok  	github.com/free5gc/udm/pkg/suci	0.021s
checkPhase completed in 45 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3
shrinking /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3...
patching script interpreter paths in /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-udm` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/gk9h1mmx3d3g0nc7r3r0yfc77h8glh4q-free5gc-udm-1.4.3/bin/free5gc-udm was not found, or is not an executable</pre>

free5gc-udr
<pre>buildPhase completed in 1 minutes 18 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/free5gc/udr/internal/sbi	0.015s
ok  	github.com/free5gc/udr/internal/util	0.008s
checkPhase completed in 31 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3
shrinking /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3/bin/cmd
checking for references to /build/ in /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3...
patching script interpreter paths in /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3
stripping (with command strip and flags -S -p) in  /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-udr` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/87aznfiqypnnfasygapy3kl40jv892wr-free5gc-udr-1.4.3/bin/free5gc-udr was not found, or is not an executable</pre>

free5gc-upf
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./lib/utlt/logger
buildPhase completed in 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3
shrinking /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3/bin/logger
checking for references to /build/ in /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3...
patching script interpreter paths in /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3
stripping (with command strip and flags -S -p) in  /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `free5gc-upf` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/lx30wpassq4hbbca33hd1dp423gjdpby-free5gc-upf-1.0.3/bin/free5gc-upf was not found, or is not an executable</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
