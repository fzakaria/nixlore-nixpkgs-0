From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: remove fuse2
Date: Wed, 20 May 2026 15:46:21 +0000
Message-ID: <521729.c4500107513@nixpkgs.nixlore.dev>
In-Reply-To: <521729@nixpkgs.nixlore.dev>
References: <521729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521729#issuecomment-4500107513
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521729`
Commit: [`a7e450a7ffa21cf00070d0398ff4d0655e394181`](https://github.com/NixOS/nixpkgs/commit/a7e450a7ffa21cf00070d0398ff4d0655e394181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7e450a7ffa21cf00070d0398ff4d0655e394181..pull/521729/head))
Merge: [`7ddcbde1a4042456193e6363f02011941d5defa0`](https://github.com/NixOS/nixpkgs/commit/7ddcbde1a4042456193e6363f02011941d5defa0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26171758527

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 16 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restic-browser
- restique

---

Error logs: `x86_64-linux`

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.007s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.004s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.004s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 16 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restic-browser
- restique

---

Error logs: `aarch64-linux`

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.006s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.003s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.029s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- backrest
- celeste
- git-annex-remote-rclone
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- resticprofile
- restique

---

Error logs: `aarch64-darwin`

rclone
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dljpsc1b5xnx7xgwfjz7ah0x8dc7sbbv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
# github.com/winfsp/cgofuse/fuse
vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go:119:10: fatal error: &#x27;fuse.h&#x27; file not found
  119 | #include &lt;fuse.h&gt;
      |          ^~~~~~~~
1 error generated.</pre>
