From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.5 -> 7.5.7
Date: Thu, 03 Dec 2026 12:31:44 +0000
Message-ID: <586113.c7378409334@nixpkgs.nixlore.dev>
In-Reply-To: <586113@nixpkgs.nixlore.dev>
References: <586113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586113#issuecomment-7378409334
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586113 --skip-package-regex ^sage`
Commit: `ecfc7be48ff85d9453cf395960b9bc648f0a8cc2`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.mip
- python314Packages.mip

  ✅ 146 packages built:

- acltoolkit
- ad-ldap-enum
- adcskiller
- adenum
- adidnsdump
- adscan
- apachetomcatscanner
- authentik
- bambuddy
- bloodhound-py
- bwbasic
- calendar-cli
- certi
- certipy
- certsync
- classicube
- clockenstein
- coercer
- conpass
- copyparty-full-buggy
- credwolf
- dfhack (dwarf-fortress-full, dwarf-fortress-packages.dwarf-fortress-full)
- donpapi
- dos2unix
- dssat
- dwarf-fortress-packages.soundSense
- edid-generator
- enum4linux-ng
- epson-escpr
- erosmb
- errands
- etesync-dav
- gtg
- halfempty
- hekatomb
- keepwn
- kerbrute
- kerbwolf
- knowsmore
- kodiPackages.steam-launcher
- krbjack
- ldapdomaindump
- ldapmonitor
- libpgf
- linuxKernel.packages.linux_6_1.ax99100
- linuxKernel.packages.linux_6_6.ax99100
- matrix-synapse-plugins.matrix-synapse-ldap3
- mitmproxy
- moonraker
- msldapdump
- netexec
- networkminer
- ntlm-challenger
- open-web-calendar
- open-webui
- openraPackages_2019.engines.bleed
- openraPackages_2019.engines.playtest
- openra_2019 (openraPackages_2019.engines.release)
- openraPackages_2019.mods.ca
- openraPackages_2019.mods.d2
- openraPackages_2019.mods.dr
- openraPackages_2019.mods.gen
- openraPackages_2019.mods.kknd
- openraPackages_2019.mods.mw
- openraPackages_2019.mods.ra2
- openraPackages_2019.mods.raclassic
- openraPackages_2019.mods.rv
- openraPackages_2019.mods.sp
- openraPackages_2019.mods.ss
- openraPackages_2019.mods.ura
- openraPackages_2019.mods.yr
- pgadmin4
- pgadmin4-desktopmode
- plann
- polenum
- powerview
- pre2k
- pygpoabuse
- pyldapsearch
- pysqlrecon
- python313Packages.automx2
- python313Packages.bloodhound
- python313Packages.caldav
- python313Packages.certihound
- python313Packages.certipy-ad
- python313Packages.devpi-ldap
- python313Packages.dploot
- python313Packages.flask-ldap3-login
- python313Packages.impacket
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.ldap3
- python313Packages.ldap3-ad-auth
- python313Packages.ldapdomaindump
- python313Packages.lsassy
- python313Packages.masky
- python313Packages.ms-active-directory
- python313Packages.pyldapsearch
- python313Packages.pywerview
- python313Packages.radicale-infcloud
- python313Packages.sectools
- python314Packages.automx2
- python314Packages.bloodhound
- python314Packages.caldav
- python314Packages.certihound
- python314Packages.certipy-ad
- python314Packages.devpi-ldap
- python314Packages.dploot
- python314Packages.flask-ldap3-login
- python314Packages.impacket
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.ldap3
- python314Packages.ldap3-ad-auth
- python314Packages.ldapdomaindump
- python314Packages.lsassy
- python314Packages.masky
- python314Packages.ms-active-directory
- python314Packages.pyldapsearch
- python314Packages.pywerview
- python314Packages.radicale-infcloud
- python314Packages.sectools
- pywhisker
- qucs-s
- qucsator-rf
- radicale
- rnote
- rubiks
- saga
- sccmhunter
- scowl
- smbclient-ng
- smbcrawler
- smbmap
- smbscan
- social-engineer-toolkit
- spearspray
- spraycharles
- squeak
- subedit
- sumorobot-manager
- taskhound
- tests.home-assistant-components.caldav
- tinyscheme
- vice
- vicinae
- wmiexec-pro
- zxtune

---

python313Packages.mip
<pre>adding &#x27;mip/highs.py&#x27;
adding &#x27;mip/lists.py&#x27;
adding &#x27;mip/log.py&#x27;
adding &#x27;mip/model.py&#x27;
adding &#x27;mip/ndarray.py&#x27;
adding &#x27;mip/solver.py&#x27;
adding &#x27;mip-1.17.6.dist-info/licenses/LICENSE&#x27;
adding &#x27;mip-1.17.6.dist-info/METADATA&#x27;
adding &#x27;mip-1.17.6.dist-info/WHEEL&#x27;
adding &#x27;mip-1.17.6.dist-info/top_level.txt&#x27;
adding &#x27;mip-1.17.6.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mip-1.17.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mip-1.17.6-py3-none-any.whl
  - cbcbox not installed</pre>
