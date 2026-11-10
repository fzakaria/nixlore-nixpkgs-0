From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.5 -> 7.5.7
Date: Tue, 10 Nov 2026 18:07:05 +0000
Message-ID: <586113.c6775230228@nixpkgs.nixlore.dev>
In-Reply-To: <586113@nixpkgs.nixlore.dev>
References: <586113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586113#issuecomment-6775230228
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586113 --skip-package-regex ^sage`
Commit: `2df1321b52b1c3256350200ce1f895263724bc89`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode
- python313Packages.mip
- python314Packages.mip

  ✅ 148 packages built:

- acltoolkit
- adcskiller
- apachetomcatscanner
- adidnsdump
- ad-ldap-enum
- bloodhound-py
- bwbasic
- adenum
- certi
- certipy
- certsync
- calendar-cli
- classicube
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
- clockenstein
- etesync-dav
- gtg
- halfempty
- hekatomb
- keepwn
- kerbrute
- kerbwolf
- bambuddy
- knowsmore
- krbjack
- ldapdomaindump
- ldapmonitor
- libpgf
- errands
- linuxKernel.packages.linux_6_1.ax99100
- matrix-synapse-plugins.matrix-synapse-ldap3
- mitmproxy
- mitmproxy2swagger
- linuxKernel.packages.linux_6_6.ax99100
- moonraker
- msldapdump
- authentik
- adscan
- ntlm-challenger
- netexec
- networkminer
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
- kodiPackages.steam-launcher
- open-web-calendar
- polenum
- pre2k
- mobsf
- pyldapsearch
- pysqlrecon
- pygpoabuse
- powerview
- python313Packages.bloodhound
- open-webui
- python313Packages.certipy-ad
- python313Packages.dploot
- python313Packages.flask-ldap3-login
- python313Packages.automx2
- python313Packages.impacket
- python313Packages.http-tools
- python313Packages.ldap3
- python313Packages.ldap3-ad-auth
- python313Packages.ldapdomaindump
- python313Packages.certihound
- python313Packages.masky
- python313Packages.lsassy
- python313Packages.ms-active-directory
- python313Packages.pyldapsearch
- python313Packages.pywerview
- python313Packages.mitmproxy
- python313Packages.sectools
- python313Packages.radicale-infcloud
- python314Packages.bloodhound
- python314Packages.automx2
- python314Packages.certihound
- python314Packages.certipy-ad
- python314Packages.devpi-ldap
- python314Packages.dploot
- python314Packages.flask-ldap3-login
- python314Packages.http-tools
- python314Packages.impacket
- python314Packages.caldav
- python314Packages.ldap3
- python314Packages.ldap3-ad-auth
- python314Packages.ldapdomaindump
- python314Packages.lsassy
- python314Packages.masky
- python314Packages.mitmproxy
- python314Packages.ms-active-directory
- python314Packages.pyldapsearch
- python314Packages.pywerview
- python314Packages.radicale-infcloud
- python313Packages.caldav
- python314Packages.sectools
- pywhisker
- qucsator-rf
- python313Packages.devpi-ldap
- rnote
- radicale
- rubiks
- sccmhunter
- scowl
- python313Packages.jupyterhub-ldapauthenticator
- smbclient-ng
- smbmap
- smbcrawler
- smbscan
- spearspray
- spraycharles
- qucs-s
- subedit
- squeak
- taskhound
- python314Packages.jupyterhub-ldapauthenticator
- tinyscheme
- vice
- sumorobot-manager
- zxtune
- wapiti
- social-engineer-toolkit
- saga
- tests.home-assistant-components.caldav

---

Error logs: `x86_64-linux`

pgadmin4
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-10 16:07:31.996 UTC [11751] LOG:  received fast shutdown request
2026-11-10 16:07:31.997 UTC [11751] LOG:  aborting any active transactions
2026-11-10 16:07:32.000 UTC [11751] LOG:  background worker &quot;logical replication launcher&quot; (PID 11760) exited with exit code 1
2026-11-10 16:07:32.000 UTC [11755] LOG:  shutting down
2026-11-10 16:07:32.000 UTC [11755] LOG:  checkpoint starting: shutdown immediate
2026-11-10 16:07:32.004 UTC [11755] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.005 s; sync files=2, longest=0.001 s, average=0.001 s; distance=6 kB, estimate=8400 kB; lsn=0/AF10D80, redo lsn=0/AF10D80
2026-11-10 16:07:32.026 UTC [11751] LOG:  database system is shut down
 done
server stopped</pre>

pgadmin4-desktopmode
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-10 16:07:32.313 UTC [11840] LOG:  received fast shutdown request
2026-11-10 16:07:32.324 UTC [11840] LOG:  aborting any active transactions
2026-11-10 16:07:32.326 UTC [11840] LOG:  background worker &quot;logical replication launcher&quot; (PID 11849) exited with exit code 1
2026-11-10 16:07:32.326 UTC [11844] LOG:  shutting down
2026-11-10 16:07:32.327 UTC [11844] LOG:  checkpoint starting: shutdown immediate
2026-11-10 16:07:32.334 UTC [11844] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.003 s, sync=0.001 s, total=0.009 s; sync files=2, longest=0.001 s, average=0.001 s; distance=6 kB, estimate=8408 kB; lsn=0/AF0EE18, redo lsn=0/AF0EE18
2026-11-10 16:07:32.358 UTC [11840] LOG:  database system is shut down
 done
server stopped</pre>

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
