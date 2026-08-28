From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.2 -> 7.0.0
Date: Fri, 28 Aug 2026 15:26:19 +0000
Message-ID: <557430.c5454400691@nixpkgs.nixlore.dev>
In-Reply-To: <557430@nixpkgs.nixlore.dev>
References: <557430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557430#issuecomment-5454400691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557430`
Commit: `6a2624551ec6979d4a22a1110101952b4cfbf974`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib

  :white_check_mark: 2 packages built:

- python313Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db

---

python313Packages.ds-analysis-lib
<pre>adding &#x27;analysis_lib/vex/vulnerabilities.py&#x27;
adding &#x27;analysis_lib/vex/data/csaf_2.0_json_schema.json&#x27;
adding &#x27;analysis_lib/vex/data/csaf_2.1_json_schema.json&#x27;
adding &#x27;analysis_lib/vex/data/cvss/cvss-v2.0.json&#x27;
adding &#x27;analysis_lib/vex/data/cvss/cvss-v3.0.json&#x27;
adding &#x27;analysis_lib/vex/data/cvss/cvss-v3.1.json&#x27;
adding &#x27;analysis_lib/vex/data/cvss/cvss-v4.0.json&#x27;
adding &#x27;ds_analysis_lib-6.3.0.dist-info/METADATA&#x27;
adding &#x27;ds_analysis_lib-6.3.0.dist-info/WHEEL&#x27;
adding &#x27;ds_analysis_lib-6.3.0.dist-info/top_level.txt&#x27;
adding &#x27;ds_analysis_lib-6.3.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ds_analysis_lib-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ds_analysis_lib-6.3.0-py3-none-any.whl
  - appthreat-vulnerability-db~=6.7.2 not satisfied by version 7.0.0</pre>
