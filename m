From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.12.2 -> 0.12.3
Date: Thu, 19 Nov 2026 16:11:06 +0000
Message-ID: <568577.c7014760343@nixpkgs.nixlore.dev>
In-Reply-To: <568577@nixpkgs.nixlore.dev>
References: <568577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568577#issuecomment-7014760343
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568577`
Commit: `f3579c821d349c90493f74dc653776556d7f4d78`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- wapiti

  ❌ 5 packages failed to build:

- conkeyscan
- python313Packages.trino-python-client
- python313Packages.otcextensions
- python314Packages.trino-python-client
- python314Packages.otcextensions

  ✅ 114 packages built:

- aws-adfs
- atomic-operator
- knowsmore
- ntdswolf
- dirsearch
- nagstamon
- evil-winrm-py
- powerview
- openstackclient
- manilaclient
- python313Packages.atlassian-python-api
- python313Packages.dpapi-ng
- prowler
- python313Packages.exchangelib
- heatclient
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- barbicanclient
- python313Packages.httpie-ntlm
- glanceclient
- python313Packages.aws-adfs
- python313Packages.pyspnego
- python313Packages.presto-python-client
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.httpx-ntlm
- python313Packages.python-manilaclient
- python313Packages.pypsrp
- adscan
- python313Packages.python-mistralclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-tds
- mistralclient
- python313Packages.python-watcherclient
- python313Packages.python-magnumclient
- python313Packages.python-zunclient
- python313Packages.python-neutronclient
- python313Packages.aodhclient
- python313Packages.requests-kerberos
- python313Packages.requests-ntlm
- python313Packages.smbprotocol
- neutronclient
- python314Packages.atlassian-python-api
- python314Packages.aws-adfs
- python313Packages.python-novaclient
- python314Packages.dpapi-ng
- python313Packages.python-troveclient
- python314Packages.httpie-ntlm
- python314Packages.httpx-ntlm
- python314Packages.dirsearch
- python314Packages.exchangelib
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- ironicclient
- python313Packages.python-zaqarclient
- openstackclient-full
- python314Packages.pyspnego
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.pypsrp
- magnumclient
- python314Packages.presto-python-client
- python314Packages.python-designateclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-cinderclient
- python313Packages.requests-credssp
- python313Packages.pywinrm
- python314Packages.python-glanceclient
- python314Packages.aodhclient
- python314Packages.python-barbicanclient
- python314Packages.python-novaclient
- python314Packages.python-swiftclient
- python314Packages.python-tds
- python314Packages.python-octaviaclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.pywinrm
- python314Packages.requests-credssp
- python314Packages.requests-kerberos
- python314Packages.requests-ntlm
- python314Packages.smbprotocol
- python314Packages.pytest-testinfra
- python314Packages.python-mistralclient
- python314Packages.pyinfra
- swiftclient
- troveclient
- sccmhunter
- watcherclient
- zunclient
- pyinfra
- python314Packages.python-manilaclient
- python314Packages.python-openstackclient
- spraycharles
- python314Packages.python-heatclient
- python313Packages.pyinfra
- python314Packages.python-neutronclient
- python313Packages.pytest-testinfra
- python314Packages.python-magnumclient
- python314Packages.python-troveclient
- trevorspray
- netexec

---

Error logs: `x86_64-linux`

python313Packages.trino-python-client
<pre>Executing pythonRemoveTestsDir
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
Check whether the following modules can be imported: trino
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for trino-python-client
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python313Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:01.346868
 - Worker 5 (99 tests) =&gt; 0:00:00.378555
 - Worker 6 (99 tests) =&gt; 0:00:00.834643
 - Worker 7 (99 tests) =&gt; 0:00:00.685086
 - Worker 8 (99 tests) =&gt; 0:00:00.859473
 - Worker 9 (99 tests) =&gt; 0:00:00.893775
 - Worker 10 (99 tests) =&gt; 0:00:00.876470
 - Worker 11 (99 tests) =&gt; 0:00:00.554877
 - Worker 12 (99 tests) =&gt; 0:00:01.346013
 - Worker 13 (99 tests) =&gt; 0:00:00.671320
 - Worker 14 (99 tests) =&gt; 0:00:00.576841
 - Worker 15 (99 tests) =&gt; 0:00:00.683741
 - Worker 16 (99 tests) =&gt; 0:00:00.615878
 - Worker 17 (99 tests) =&gt; 0:00:01.258270
 - Worker 18 (99 tests) =&gt; 0:00:00.598479
 - Worker 19 (99 tests) =&gt; 0:00:00.593421
 - Worker 20 (99 tests) =&gt; 0:00:00.616264
 - Worker 21 (99 tests) =&gt; 0:00:01.125584
 - Worker 22 (99 tests) =&gt; 0:00:00.935349
 - Worker 23 (99 tests) =&gt; 0:00:00.813351</pre>

python314Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:01.151984
 - Worker 5 (99 tests) =&gt; 0:00:00.712842
 - Worker 6 (99 tests) =&gt; 0:00:00.770648
 - Worker 7 (99 tests) =&gt; 0:00:00.819574
 - Worker 8 (99 tests) =&gt; 0:00:00.817904
 - Worker 9 (99 tests) =&gt; 0:00:00.977924
 - Worker 10 (99 tests) =&gt; 0:00:00.623902
 - Worker 11 (99 tests) =&gt; 0:00:00.559500
 - Worker 12 (99 tests) =&gt; 0:00:01.194298
 - Worker 13 (99 tests) =&gt; 0:00:00.781212
 - Worker 14 (99 tests) =&gt; 0:00:00.624197
 - Worker 15 (99 tests) =&gt; 0:00:00.569407
 - Worker 16 (99 tests) =&gt; 0:00:00.587774
 - Worker 17 (99 tests) =&gt; 0:00:01.138717
 - Worker 18 (99 tests) =&gt; 0:00:00.669820
 - Worker 19 (99 tests) =&gt; 0:00:00.903773
 - Worker 20 (99 tests) =&gt; 0:00:00.835271
 - Worker 21 (99 tests) =&gt; 0:00:00.916907
 - Worker 22 (99 tests) =&gt; 0:00:01.054281
 - Worker 23 (99 tests) =&gt; 0:00:01.032022</pre>
