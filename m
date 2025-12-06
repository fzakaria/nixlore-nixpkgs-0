From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.test-results-parser: 0.5.4 -> 0.6.1
Date: Sat, 06 Dec 2025 22:52:05 +0000
Message-ID: <462484.c3621328323@nixpkgs.nixlore.dev>
In-Reply-To: <462484@nixpkgs.nixlore.dev>
References: <462484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462484#issuecomment-3621328323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462484`
Commit: `e6a6669b4c2da2fe4854f8cbc11884a2b2133d0b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- codecov-cli
- codecov-cli.dist

  :white_check_mark: 4 packages built:

- python312Packages.test-results-parser
- python312Packages.test-results-parser.dist
- python313Packages.test-results-parser
- python313Packages.test-results-parser.dist

---

Error logs: `x86_64-linux`

codecov-cli
<pre>adding &#x27;codecov_cli/services/upload_coverage/__init__.py&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/METADATA&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/WHEEL&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/top_level.txt&#x27;
adding &#x27;codecov_cli-10.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built codecov_cli-10.4.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/codecov_cli-10.4.0...OK
Repacking wheel as ./codecov_cli-10.4.0-cp313-cp313-linux_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for codecov_cli-10.4.0-cp313-cp313-linux_x86_64.whl
  - test-results-parser==0.5.4 not satisfied by version 0.6.1</pre>
