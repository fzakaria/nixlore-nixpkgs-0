From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sun, 12 Oct 2025 17:03:31 +0000
Message-ID: <444742.rc2424601998@nixpkgs.nixlore.dev>
In-Reply-To: <444742.rc2422581151@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.rc2422581151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2424601998
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix

```
tt-topology> Executing versionCheckPhase
tt-topology> Did not find version 1.2.13 in the output of the command /nix/store/4dmbhrv4hc6cj9vg8gga11wb7cjvpknl-tt-topology-1.2.13/bin/tt-topology --version
tt-topology> Traceback (most recent call last):
tt-topology>   File "{{storeDir}}/bin/.tt-topology-wrapped", line 6, in <module>
tt-topology>     from tt_topology import main
tt-topology>   File "{{storeDir}}/lib/python3.13/site-packages/tt_topology/__init__.py", line 7, in <module>
tt-topology>     from .tt_topology import *
tt-topology>   File "{{storeDir}}/lib/python3.13/site-packages/tt_topology/tt_topology.py", line 13, in <module>
tt-topology>     import pkg_resources
tt-topology> ModuleNotFoundError: No module named 'pkg_resources'
```
