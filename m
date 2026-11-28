From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.12.3 -> 0.12.4
Date: Sat, 28 Nov 2026 09:16:09 +0000
Message-ID: <594501.c7237128248@nixpkgs.nixlore.dev>
In-Reply-To: <594501@nixpkgs.nixlore.dev>
References: <594501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594501#issuecomment-7237128248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594501`
Commit: `627b669a69803352acd6f0ecb0c90e38157b537b`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.otcextensions
- python314Packages.otcextensions

  ✅ 120 packages built:

- aws-adfs
- fedpkg
- conkeyscan
- evil-winrm-py
- atomic-operator
- knowsmore
- dirsearch
- nagstamon
- glanceclient
- ntdswolf
- ironicclient
- python313Packages.atlassian-python-api
- barbicanclient
- python313Packages.aws-adfs
- python313Packages.dpapi-ng
- python313Packages.exchangelib
- python313Packages.bodhi-client
- python313Packages.httpx-ntlm
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- openstackclient
- python313Packages.presto-python-client
- prowler
- mistralclient
- python313Packages.pyspnego
- manilaclient
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-glanceclient
- magnumclient
- python313Packages.httpie-ntlm
- python313Packages.python-keystoneclient
- python313Packages.pypsrp
- python313Packages.python-ironicclient
- python313Packages.python-mistralclient
- python313Packages.python-designateclient
- neutronclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-manilaclient
- python313Packages.python-tds
- python313Packages.python-watcherclient
- python313Packages.python-neutronclient
- python313Packages.python-zunclient
- python313Packages.pywinrm
- python313Packages.requests-credssp
- python313Packages.requests-kerberos
- python313Packages.requests-ntlm
- python313Packages.smbprotocol
- python313Packages.python-zaqarclient
- python313Packages.trino
- python313Packages.python-heatclient
- python313Packages.aodhclient
- heatclient
- python313Packages.python-novaclient
- python314Packages.dpapi-ng
- python314Packages.atlassian-python-api
- python314Packages.bodhi-client
- python314Packages.httpx-ntlm
- python313Packages.python-magnumclient
- python314Packages.keystoneauth1
- python314Packages.aws-adfs
- python314Packages.exchangelib
- python313Packages.python-troveclient
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.openstacksdk
- python314Packages.pypsrp
- python314Packages.pyspnego
- openstackclient-full
- python314Packages.dirsearch
- python314Packages.aodhclient
- python314Packages.python-barbicanclient
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- python314Packages.python-ironicclient
- python314Packages.python-cinderclient
- python314Packages.python-keystoneclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-neutronclient
- python314Packages.python-tds
- python314Packages.python-swiftclient
- python314Packages.python-heatclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.pywinrm
- python314Packages.requests-credssp
- python314Packages.requests-kerberos
- python314Packages.requests-ntlm
- python314Packages.smbprotocol
- python314Packages.trino
- sccmhunter
- spraycharles
- python314Packages.python-magnumclient
- trevorspray
- python314Packages.python-designateclient
- watcherclient
- zunclient
- python314Packages.presto-python-client
- swiftclient
- python314Packages.httpie-ntlm
- python314Packages.python-troveclient
- python314Packages.pytest-testinfra
- powerview
- python313Packages.pytest-testinfra
- python314Packages.python-zunclient
- python314Packages.pyinfra
- troveclient
- python313Packages.pyinfra
- pyinfra
- netexec
- adscan

---

python313Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:01.288425
 - Worker 5 (99 tests) =&gt; 0:00:00.732852
 - Worker 6 (99 tests) =&gt; 0:00:00.793310
 - Worker 7 (99 tests) =&gt; 0:00:00.812862
 - Worker 8 (99 tests) =&gt; 0:00:00.857266
 - Worker 9 (99 tests) =&gt; 0:00:00.787983
 - Worker 10 (99 tests) =&gt; 0:00:00.874195
 - Worker 11 (99 tests) =&gt; 0:00:00.450234
 - Worker 12 (99 tests) =&gt; 0:00:01.213186
 - Worker 13 (99 tests) =&gt; 0:00:00.677129
 - Worker 14 (99 tests) =&gt; 0:00:00.637754
 - Worker 15 (99 tests) =&gt; 0:00:00.824203
 - Worker 16 (99 tests) =&gt; 0:00:00.697348
 - Worker 17 (99 tests) =&gt; 0:00:01.273990
 - Worker 18 (99 tests) =&gt; 0:00:00.705920
 - Worker 19 (99 tests) =&gt; 0:00:00.974992
 - Worker 20 (99 tests) =&gt; 0:00:00.813544
 - Worker 21 (99 tests) =&gt; 0:00:00.924063
 - Worker 22 (99 tests) =&gt; 0:00:01.046571
 - Worker 23 (99 tests) =&gt; 0:00:00.752823</pre>

python314Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:01.066864
 - Worker 5 (99 tests) =&gt; 0:00:00.741874
 - Worker 6 (99 tests) =&gt; 0:00:00.786581
 - Worker 7 (99 tests) =&gt; 0:00:00.752888
 - Worker 8 (99 tests) =&gt; 0:00:00.766464
 - Worker 9 (99 tests) =&gt; 0:00:00.848370
 - Worker 10 (99 tests) =&gt; 0:00:00.862695
 - Worker 11 (99 tests) =&gt; 0:00:00.710558
 - Worker 12 (99 tests) =&gt; 0:00:01.216078
 - Worker 13 (99 tests) =&gt; 0:00:00.648060
 - Worker 14 (99 tests) =&gt; 0:00:00.607894
 - Worker 15 (99 tests) =&gt; 0:00:00.645074
 - Worker 16 (99 tests) =&gt; 0:00:00.587154
 - Worker 17 (99 tests) =&gt; 0:00:01.065658
 - Worker 18 (99 tests) =&gt; 0:00:00.747403
 - Worker 19 (99 tests) =&gt; 0:00:00.769014
 - Worker 20 (99 tests) =&gt; 0:00:00.812774
 - Worker 21 (99 tests) =&gt; 0:00:00.861797
 - Worker 22 (99 tests) =&gt; 0:00:00.971760
 - Worker 23 (99 tests) =&gt; 0:00:00.940743</pre>
