From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycep-parser: fix build failure
Date: Fri, 27 Feb 2026 15:39:57 +0000
Message-ID: <494518.c3973619118@nixpkgs.nixlore.dev>
In-Reply-To: <494518@nixpkgs.nixlore.dev>
References: <494518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494518#issuecomment-3973619118
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494518`
Commit: `dc290a6bf640f081fb347f2693a5486ccee03f2c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- checkov
- checkov.dist

  :white_check_mark: 4 packages built:

- python313Packages.pycep-parser
- python313Packages.pycep-parser.dist
- python314Packages.pycep-parser
- python314Packages.pycep-parser.dist

---

Error logs: `x86_64-linux`

checkov
<pre>adding &#x27;sast_integration_tests/prepare_data.sh&#x27;
adding &#x27;sast_integration_tests/run_integration_tests.sh&#x27;
adding &#x27;sast_integration_tests/test_checkov_sast_report.py&#x27;
adding &#x27;checkov-3.2.504.dist-info/METADATA&#x27;
adding &#x27;checkov-3.2.504.dist-info/WHEEL&#x27;
adding &#x27;checkov-3.2.504.dist-info/top_level.txt&#x27;
adding &#x27;checkov-3.2.504.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built checkov-3.2.504-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/checkov-3.2.504...OK
Repacking wheel as ./checkov-3.2.504-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for checkov-3.2.504-py3-none-any.whl
  - aiodns&lt;4.0.0,&gt;=3.0.0 not satisfied by version 4.0.0</pre>
