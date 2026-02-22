From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: 2.1.1-unstable-2023-11-28 -> 2.1.1-unstable-2026-01-22
Date: Sun, 22 Feb 2026 23:35:15 +0000
Message-ID: <492911.rc2838654702@nixpkgs.nixlore.dev>
In-Reply-To: <492911.rc2838558113@nixpkgs.nixlore.dev>
References: <492911@nixpkgs.nixlore.dev> <492911.rc2838558113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492911#discussion_r2838654702
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix

Yes. At least as of master 74dc49202fbf.

```
path '/home/jan/devel/nixpkgs/pkgs/development/python-modules/devpi-ldap' does not contain a 'flake.nix', searching up
warning: Git tree '/home/jan/devel/nixpkgs' is dirty
error: Cannot build '/nix/store/ryylg8p5fr13k1qzzhshnzjqhnzcnwwx-python3.14-devpi-ldap-2.1.1-unstable-2023-11-28.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/110z545zx7qj6b08vawdpbgvgijbjzsr-python3.14-devpi-ldap-2.1.1-unstable-2023-11-28-dist
         /nix/store/ifbk4ksh5mzkkwl2kddmk77x5pmjc03r-python3.14-devpi-ldap-2.1.1-unstable-2023-11-28
       Last 25 log lines:
       > copying build/lib/devpi-ldap.py -> build/bdist.linux-x86_64/wheel/.
       > creating build/bdist.linux-x86_64/wheel/devpi_ldap
       > copying build/lib/devpi_ldap/__init__.py -> build/bdist.linux-x86_64/wheel/./devpi_ldap
       > copying build/lib/devpi_ldap/main.py -> build/bdist.linux-x86_64/wheel/./devpi_ldap
       > running install_egg_info
       > Copying devpi_ldap.egg-info to build/bdist.linux-x86_64/wheel/./devpi_ldap-2.1.1-py3.14.egg-info
       > running install_scripts
       > creating build/bdist.linux-x86_64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
       > creating '/build/source/dist/.tmp-f9njv7jt/devpi_ldap-2.1.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
       > adding 'devpi-ldap.py'
       > adding 'devpi_ldap/__init__.py'
       > adding 'devpi_ldap/main.py'
       > adding 'devpi_ldap-2.1.1.dist-info/METADATA'
       > adding 'devpi_ldap-2.1.1.dist-info/WHEEL'
       > adding 'devpi_ldap-2.1.1.dist-info/entry_points.txt'
       > adding 'devpi_ldap-2.1.1.dist-info/top_level.txt'
       > adding 'devpi_ldap-2.1.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
       >   - devpi-server not installed
       For full logs, run:
         nix log /nix/store/ryylg8p5fr13k1qzzhshnzjqhnzcnwwx-python3.14-devpi-ldap-2.1.1-unstable-2023-11-28.drv
 ```
 It can't find its runtime dependencies, eventhough the same expression works with Python 3.13.
