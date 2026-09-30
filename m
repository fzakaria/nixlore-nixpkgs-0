From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.12.2 -> 0.12.3
Date: Wed, 30 Sep 2026 11:13:25 +0000
Message-ID: <568577.c5910019578@nixpkgs.nixlore.dev>
In-Reply-To: <568577@nixpkgs.nixlore.dev>
References: <568577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568577#issuecomment-5910019578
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

  ❌ 3 packages failed to build:

- python313Packages.trino-python-client
- python314Packages.trino-python-client
- prowler

  ✅ 117 packages built:

- aws-adfs
- evil-winrm-py
- dirsearch
- atomic-operator
- ntdswolf
- conkeyscan
- knowsmore
- nagstamon
- powerview
- pyinfra
- mistralclient
- python313Packages.aws-adfs
- python313Packages.dpapi-ng
- python313Packages.exchangelib
- python313Packages.httpie-ntlm
- python313Packages.httpx-ntlm
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- ironicclient
- python313Packages.osc-lib
- python313Packages.osc-placement
- neutronclient
- openstackclient
- manilaclient
- barbicanclient
- python313Packages.pyspnego
- python313Packages.os-client-config
- magnumclient
- python313Packages.presto-python-client
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-cinderclient
- glanceclient
- python313Packages.python-keystoneclient
- python313Packages.pypsrp
- python313Packages.python-manilaclient
- python313Packages.aodhclient
- python313Packages.python-neutronclient
- python313Packages.python-barbicanclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-mistralclient
- python313Packages.python-tds
- python313Packages.python-novaclient
- python313Packages.atlassian-python-api
- python313Packages.python-swiftclient
- python313Packages.python-ironicclient
- python313Packages.pywinrm
- python313Packages.requests-credssp
- python313Packages.requests-kerberos
- python313Packages.requests-ntlm
- python313Packages.smbprotocol
- python313Packages.python-heatclient
- python313Packages.otcextensions
- heatclient
- python313Packages.python-magnumclient
- python314Packages.atlassian-python-api
- python314Packages.dpapi-ng
- python313Packages.python-troveclient
- python313Packages.python-zunclient
- python313Packages.python-zaqarclient
- python314Packages.exchangelib
- python313Packages.python-watcherclient
- python314Packages.httpx-ntlm
- openstackclient-full
- python314Packages.dirsearch
- python314Packages.aws-adfs
- python314Packages.presto-python-client
- python314Packages.pypsrp
- python314Packages.pyspnego
- python314Packages.pyinfra
- python314Packages.pytest-testinfra
- python314Packages.httpie-ntlm
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.osc-lib
- python314Packages.python-ironicclient
- python314Packages.python-designateclient
- python314Packages.python-cinderclient
- python314Packages.python-barbicanclient
- python314Packages.python-manilaclient
- python314Packages.osc-placement
- python313Packages.pytest-testinfra
- python313Packages.pyinfra
- python314Packages.aodhclient
- python314Packages.python-novaclient
- python314Packages.python-tds
- python314Packages.python-keystoneclient
- python314Packages.python-openstackclient
- python314Packages.otcextensions
- python314Packages.python-zunclient
- python314Packages.pywinrm
- python314Packages.requests-credssp
- python314Packages.requests-kerberos
- python314Packages.requests-ntlm
- python314Packages.smbprotocol
- python314Packages.python-octaviaclient
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- sccmhunter
- python314Packages.python-magnumclient
- troveclient
- python314Packages.python-swiftclient
- python314Packages.python-heatclient
- python314Packages.python-watcherclient
- python314Packages.python-neutronclient
- python314Packages.python-zaqarclient
- watcherclient
- zunclient
- swiftclient
- spraycharles
- python314Packages.python-mistralclient
- python314Packages.python-troveclient
- wapiti
- trevorspray
- netexec
- adscan

---

python313Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>

python314Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>
