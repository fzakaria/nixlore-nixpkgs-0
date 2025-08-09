From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.ldap3: fix dist version
Date: Sat, 09 Aug 2025 14:26:10 +0000
Message-ID: <432263.c3171097949@nixpkgs.nixlore.dev>
In-Reply-To: <432263@nixpkgs.nixlore.dev>
References: <432263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432263#issuecomment-3171097949
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432263`
Commit: `cc12b8ffb84938b332e94d9ff3b003d52265229b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.devpi-ldap
- python312Packages.devpi-ldap.dist

  :white_check_mark: 133 packages built:

- acltoolkit
- acltoolkit.dist
- ad-ldap-enum
- adcskiller
- adenum
- adidnsdump
- adidnsdump.dist
- apachetomcatscanner
- apachetomcatscanner.dist
- authentik
- bloodhound-py (python313Packages.bloodhound-py)
- bloodhound-py.dist (python313Packages.bloodhound-py.dist)
- breads-ad
- breads-ad.dist
- certi
- certi.dist
- certipy (python313Packages.certipy-ad)
- certipy.dist (python313Packages.certipy-ad.dist)
- certsync
- certsync.dist
- coercer
- coercer.dist
- conpass
- conpass.dist
- donpapi
- donpapi.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- etesync-dav
- etesync-dav.dist
- hekatomb
- hekatomb.dist
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- knowsmore
- knowsmore.dist
- krbjack
- krbjack.dist
- ldapdomaindump (python313Packages.ldapdomaindump)
- ldapdomaindump.dist (python313Packages.ldapdomaindump.dist)
- ldapmonitor
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- moonraker
- msldapdump
- netexec
- netexec.dist
- ntlm-challenger
- open-webui
- open-webui.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- polenum
- pre2k
- pre2k.dist
- pysqlrecon
- pysqlrecon.dist
- python312Packages.automx2
- python312Packages.automx2.dist
- python312Packages.bloodhound-py
- python312Packages.bloodhound-py.dist
- python312Packages.certipy-ad
- python312Packages.certipy-ad.dist
- python312Packages.dploot
- python312Packages.dploot.dist
- python312Packages.impacket
- python312Packages.impacket.dist
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.ldap3
- python312Packages.ldap3.dist
- python312Packages.ldapdomaindump
- python312Packages.ldapdomaindump.dist
- python312Packages.lsassy
- python312Packages.lsassy.dist
- python312Packages.masky
- python312Packages.masky.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.ms-active-directory
- python312Packages.ms-active-directory.dist
- python312Packages.pywerview
- python312Packages.pywerview.dist
- python312Packages.radicale-infcloud
- python312Packages.radicale-infcloud.dist
- python312Packages.sectools
- python312Packages.sectools.dist
- python313Packages.automx2
- python313Packages.automx2.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.dploot
- python313Packages.dploot.dist
- python313Packages.impacket
- python313Packages.impacket.dist
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.ldap3
- python313Packages.ldap3.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.masky
- python313Packages.masky.dist
- python313Packages.ms-active-directory
- python313Packages.ms-active-directory.dist
- python313Packages.pywerview
- python313Packages.pywerview.dist
- python313Packages.radicale-infcloud
- python313Packages.radicale-infcloud.dist
- python313Packages.sectools
- python313Packages.sectools.dist
- radicale
- radicale.dist
- sccmhunter
- sccmhunter.dist
- smbclient-ng
- smbclient-ng.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit
- wapiti
- wapiti.dist

---

Error logs: `x86_64-linux`

python312Packages.devpi-ldap
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
creating '/build/source/dist/.tmp-h89mvxvt/devpi_ldap-2.1.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'devpi-ldap.py'
adding 'devpi_ldap/__init__.py'
adding 'devpi_ldap/main.py'
adding 'devpi_ldap-2.1.1.dist-info/METADATA'
adding 'devpi_ldap-2.1.1.dist-info/WHEEL'
adding 'devpi_ldap-2.1.1.dist-info/entry_points.txt'
adding 'devpi_ldap-2.1.1.dist-info/top_level.txt'
adding 'devpi_ldap-2.1.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed</pre>
