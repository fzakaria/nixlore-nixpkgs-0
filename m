From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.12.1 -> 0.12.2
Date: Mon, 31 Aug 2026 21:46:47 +0000
Message-ID: <558382.c5485103110@nixpkgs.nixlore.dev>
In-Reply-To: <558382@nixpkgs.nixlore.dev>
References: <558382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558382#issuecomment-5485103110
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558382`
Commit: `b0ab4643acf4d039b792ba278d9d3b6f5e96a7d0`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.dirsearch
- python313Packages.trino-python-client
- python314Packages.dirsearch
- python314Packages.trino-python-client

  :white_check_mark: 113 packages built:

- adscan
- atomic-operator
- aws-adfs
- barbicanclient
- conkeyscan
- evil-winrm-py
- glanceclient
- heatclient
- ironicclient
- knowsmore
- magnumclient
- manilaclient
- mistralclient
- nagstamon
- netexec
- neutronclient
- openstackclient
- openstackclient-full
- powerview
- prowler
- pyinfra
- python313Packages.aodhclient
- python313Packages.atlassian-python-api
- python313Packages.aws-adfs
- python313Packages.exchangelib
- python313Packages.httpie-ntlm
- python313Packages.httpx-ntlm
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.otcextensions
- python313Packages.presto-python-client
- python313Packages.pyinfra
- python313Packages.pypsrp
- python313Packages.pyspnego
- python313Packages.pytest-testinfra
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-tds
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.pywinrm
- python313Packages.requests-credssp
- python313Packages.requests-kerberos
- python313Packages.requests-ntlm
- python313Packages.smbprotocol
- python314Packages.aodhclient
- python314Packages.atlassian-python-api
- python314Packages.aws-adfs
- python314Packages.exchangelib
- python314Packages.httpie-ntlm
- python314Packages.httpx-ntlm
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.otcextensions
- python314Packages.presto-python-client
- python314Packages.pyinfra
- python314Packages.pypsrp
- python314Packages.pyspnego
- python314Packages.pytest-testinfra
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-tds
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.pywinrm
- python314Packages.requests-credssp
- python314Packages.requests-kerberos
- python314Packages.requests-ntlm
- python314Packages.smbprotocol
- sccmhunter
- spraycharles
- swiftclient
- trevorspray
- troveclient
- wapiti
- watcherclient
- zunclient

---

Error logs: `x86_64-linux`

python313Packages.dirsearch
<pre>    return hook(config_settings)
  File &quot;/nix/store/8rm1jprly70ngf1ymjfsd0fm4lkppqn5-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8rm1jprly70ngf1ymjfsd0fm4lkppqn5-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/8rm1jprly70ngf1ymjfsd0fm4lkppqn5-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8rm1jprly70ngf1ymjfsd0fm4lkppqn5-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
  File &quot;/build/source/lib/core/installation.py&quot;, line 22, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>

python314Packages.dirsearch
<pre>    return hook(config_settings)
  File &quot;/nix/store/3zlx10nf4db20nvmiyylvkk9wrsbb3as-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3zlx10nf4db20nvmiyylvkk9wrsbb3as-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3zlx10nf4db20nvmiyylvkk9wrsbb3as-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3zlx10nf4db20nvmiyylvkk9wrsbb3as-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
  File &quot;/build/source/lib/core/installation.py&quot;, line 22, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>
