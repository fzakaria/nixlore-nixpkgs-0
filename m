From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: init at 0.0.319
Date: Sun, 05 Apr 2026 14:32:29 +0000
Message-ID: <503764.c4188979234@nixpkgs.nixlore.dev>
In-Reply-To: <503764@nixpkgs.nixlore.dev>
References: <503764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503764#issuecomment-4188979234
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503764`
Commit: [`b1f3249a31d2047da86ead60ea428af4971d4609`](https://github.com/NixOS/nixpkgs/commit/b1f3249a31d2047da86ead60ea428af4971d4609) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1f3249a31d2047da86ead60ea428af4971d4609..pull/503764/head))
Merge: [`b3ce8f006911bd0651404acd446ee66028497fc7`](https://github.com/NixOS/nixpkgs/commit/b3ce8f006911bd0651404acd446ee66028497fc7)

Logs: https://github.com/EpicEric/nixpkgs-review-gha/actions/runs/24003533622

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- daktari
- daktari.dist

---

Error logs: `x86_64-linux`

daktari
<pre>adding &#x27;daktari/checks/yarn.py&#x27;
adding &#x27;daktari/resources/__init__.py&#x27;
adding &#x27;daktari/resources/daktari-local-template.yaml&#x27;
adding &#x27;daktari/resources/mock_cert.pem&#x27;
adding &#x27;daktari-0.0.313.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/METADATA&#x27;
adding &#x27;daktari-0.0.313.dist-info/WHEEL&#x27;
adding &#x27;daktari-0.0.313.dist-info/entry_points.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/top_level.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built daktari-0.0.313-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daktari-0.0.313-py3-none-any.whl
  - pyobjc-core not installed
  - pyobjc-framework-cocoa not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- daktari
- daktari.dist

---

Error logs: `aarch64-linux`

daktari
<pre>adding &#x27;daktari/checks/yarn.py&#x27;
adding &#x27;daktari/resources/__init__.py&#x27;
adding &#x27;daktari/resources/daktari-local-template.yaml&#x27;
adding &#x27;daktari/resources/mock_cert.pem&#x27;
adding &#x27;daktari-0.0.313.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/METADATA&#x27;
adding &#x27;daktari-0.0.313.dist-info/WHEEL&#x27;
adding &#x27;daktari-0.0.313.dist-info/entry_points.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/top_level.txt&#x27;
adding &#x27;daktari-0.0.313.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built daktari-0.0.313-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daktari-0.0.313-py3-none-any.whl
  - pyobjc-core not installed
  - pyobjc-framework-cocoa not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- daktari
- daktari.dist
