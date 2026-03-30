From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cryptolyzer: 1.0.2 -> 1.1.0
Date: Mon, 30 Mar 2026 08:48:46 +0000
Message-ID: <504919.c4153329957@nixpkgs.nixlore.dev>
In-Reply-To: <504919@nixpkgs.nixlore.dev>
References: <504919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504919#issuecomment-4153329957
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#504919](https://github.com/NixOS/nixpkgs/pull/504919)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504919`
Commit: [`0327b057fbd6c7c094085bc78539d81de9d53984`](https://github.com/NixOS/nixpkgs/commit/0327b057fbd6c7c094085bc78539d81de9d53984) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0327b057fbd6c7c094085bc78539d81de9d53984..pull/504919/head))
Merge: [`41d638ea0fa14a385d333e902827bc408448e5ba`](https://github.com/NixOS/nixpkgs/commit/41d638ea0fa14a385d333e902827bc408448e5ba)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/23735589564

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptodatahub
- python313Packages.cryptodatahub.dist
- python314Packages.cryptodatahub
- python314Packages.cryptodatahub.dist

---

Error logs: `x86_64-linux`

python313Packages.cryptoparser
<pre>adding &#x27;test/tls/test_ldap.py&#x27;
adding &#x27;test/tls/test_mysql.py&#x27;
adding &#x27;test/tls/test_openvpn.py&#x27;
adding &#x27;test/tls/test_postgresql.py&#x27;
adding &#x27;test/tls/test_rdp.py&#x27;
adding &#x27;test/tls/test_record.py&#x27;
adding &#x27;test/tls/test_version.py&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cryptoparser-1.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.2-py3-none-any.whl
  - cryptodatahub==1.0.2 not satisfied by version 1.1.0</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptodatahub
- python313Packages.cryptodatahub.dist
- python314Packages.cryptodatahub
- python314Packages.cryptodatahub.dist

---

Error logs: `aarch64-linux`

python313Packages.cryptoparser
<pre>adding &#x27;test/tls/test_ldap.py&#x27;
adding &#x27;test/tls/test_mysql.py&#x27;
adding &#x27;test/tls/test_openvpn.py&#x27;
adding &#x27;test/tls/test_postgresql.py&#x27;
adding &#x27;test/tls/test_rdp.py&#x27;
adding &#x27;test/tls/test_record.py&#x27;
adding &#x27;test/tls/test_version.py&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built cryptoparser-1.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.2-py3-none-any.whl
  - cryptodatahub==1.0.2 not satisfied by version 1.1.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptodatahub
- python313Packages.cryptodatahub.dist
- python314Packages.cryptodatahub
- python314Packages.cryptodatahub.dist

---

Error logs: `x86_64-darwin`

python313Packages.cryptoparser
<pre>adding &#x27;test/tls/test_ldap.py&#x27;
adding &#x27;test/tls/test_mysql.py&#x27;
adding &#x27;test/tls/test_openvpn.py&#x27;
adding &#x27;test/tls/test_postgresql.py&#x27;
adding &#x27;test/tls/test_rdp.py&#x27;
adding &#x27;test/tls/test_record.py&#x27;
adding &#x27;test/tls/test_version.py&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built cryptoparser-1.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.2-py3-none-any.whl
  - cryptodatahub==1.0.2 not satisfied by version 1.1.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptodatahub
- python313Packages.cryptodatahub.dist
- python314Packages.cryptodatahub
- python314Packages.cryptodatahub.dist

---

Error logs: `aarch64-darwin`

python313Packages.cryptoparser
<pre>adding &#x27;test/tls/test_ldap.py&#x27;
adding &#x27;test/tls/test_mysql.py&#x27;
adding &#x27;test/tls/test_openvpn.py&#x27;
adding &#x27;test/tls/test_postgresql.py&#x27;
adding &#x27;test/tls/test_rdp.py&#x27;
adding &#x27;test/tls/test_record.py&#x27;
adding &#x27;test/tls/test_version.py&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built cryptoparser-1.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.2-py3-none-any.whl
  - cryptodatahub==1.0.2 not satisfied by version 1.1.0</pre>
