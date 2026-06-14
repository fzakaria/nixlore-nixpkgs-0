From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving `format` to `pyproject`
Date: Sun, 14 Jun 2026 18:25:18 +0000
Message-ID: <515974.c4702645954@nixpkgs.nixlore.dev>
In-Reply-To: <515974@nixpkgs.nixlore.dev>
References: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974#issuecomment-4702645954
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made [a script](https://gist.github.com/Ambossmann/36afe630a0d55e3d6217a6334ce41157) to get packages that are actually already fixed but don't have a linked PR here:

- i3-balance-workspace: #491803
- i3-resurrect: #491803
- jellyfishne: Doesn't seem to exist. If jellyfish is meant, that was fixed with #515980
- keepkey-agent: #499027
- ledger-agent: #499027
- m2r: #524639
- picard: #515936
- picosnitch: #527851
- pylint-exit: #524639
- python313Packages.afsapi: #517365
- python313Packages.airthings-cloud: #511108
- python313Packages.arabic-reshaper: #525036
- python313Packages.aspy-refactor-imports: #523031
- python313Packages.azure-mgmt-policyinsights: #524179
- python313Packages.bitmath: #524189
- python313Packages.chromaprint: #524639
- python313Packages.convertdate: #518100
- python313Packages.cypari2: #524260
- python313Packages.django-mdeditor: #515503
- python313Packages.duct-py: #502906
- python313Packages.fusepy: #525776
- python313Packages.fvs: #511730
- python313Packages.jmespath: #514842
- python313Packages.konnected: #527384
- python313Packages.libusbsio: #528570
- python313Packages.marisa: #458247
- python313Packages.mpmath: #502465
- python313Packages.pamela: #516186
- python313Packages.pims: #526365
- python313Packages.pyintesishome: #515905
- python313Packages.python-openzwave: #519942
- python313Packages.simple-dftd3: #517332
- python313Packages.sympy: #522319
- python313Packages.ultraheat-api: #527384
- python313Packages.vsure: #520368
- termdown: #519538
- twitch-chat-downloader: #517544

This data is based on the `nixos-unstable` my system is built from. As such it could have missed some recently fixed packages, but it shouldn't have any packages fixed in super new PRs which haven't been added here yet.

Also, `python3Packages.dogtail` has an open draft PR at #504020, but the last change to that was done 3 months ago.
