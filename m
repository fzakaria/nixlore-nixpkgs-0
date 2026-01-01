From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptodatahub: 1.0.0 -> 1.0.2, add ngi team
Date: Thu, 01 Jan 2026 04:41:33 +0000
Message-ID: <475782.c3703258340@nixpkgs.nixlore.dev>
In-Reply-To: <475782@nixpkgs.nixlore.dev>
References: <475782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475782#issuecomment-3703258340
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475782`
Commit: [`3faa1bb9f3afb9364f9a9d2db7d0d6e3c89e596a`](https://github.com/NixOS/nixpkgs/commit/3faa1bb9f3afb9364f9a9d2db7d0d6e3c89e596a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3faa1bb9f3afb9364f9a9d2db7d0d6e3c89e596a..pull/475782/head))
Merge: [`11269b45d2db6c887174f2e23e9100f45454c521`](https://github.com/NixOS/nixpkgs/commit/11269b45d2db6c887174f2e23e9100f45454c521)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20632612647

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
adding &#x27;cryptoparser-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cryptoparser-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.0-py3-none-any.whl
  - cryptodatahub==1.0.0 not satisfied by version 1.0.2</pre>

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
adding &#x27;cryptoparser-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built cryptoparser-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.0-py3-none-any.whl
  - cryptodatahub==1.0.0 not satisfied by version 1.0.2</pre>

---
### `x86_64-darwin` (sandbox = false)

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
adding &#x27;cryptoparser-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built cryptoparser-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.0-py3-none-any.whl
  - cryptodatahub==1.0.0 not satisfied by version 1.0.2</pre>

---
### `aarch64-darwin` (sandbox = false)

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
adding &#x27;cryptoparser-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptoparser-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built cryptoparser-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptoparser-1.0.0-py3-none-any.whl
  - cryptodatahub==1.0.0 not satisfied by version 1.0.2</pre>
