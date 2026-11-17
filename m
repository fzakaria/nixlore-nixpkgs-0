From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ddgs: 9.16.0 -> 9.16.1
Date: Tue, 17 Nov 2026 10:06:13 +0000
Message-ID: <581194.c6944919022@nixpkgs.nixlore.dev>
In-Reply-To: <581194@nixpkgs.nixlore.dev>
References: <581194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581194#issuecomment-6944919022
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ZeikoFr. I originally made this PR because there was some failing associated with the update of ddgs, but got caught out by work ahah. It looks like my fix was not needed anyway, so I'll just close the PR. Thank you :)
```
$ hydra-check --arch=aarch64-darwin python313Packages.ddgs
Build Status for python313Packages.ddgs.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.ddgs.aarch64-darwin
✔                      python3.13-ddgs-9.16.1  2026-11-11  https://hydra.nixos.org/build/353079963
✔                      python3.13-ddgs-9.16.0  2026-11-10  https://hydra.nixos.org/build/352873653
```
```
$ hydra-check --arch=aarch64-linux python313Packages.ddgs
Build Status for nixpkgs.python313Packages.ddgs.aarch64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.ddgs.aarch64-linux
✔                      python3.13-ddgs-9.16.1  2026-11-12  https://hydra.nixos.org/build/353093166
✔                      python3.13-ddgs-9.16.0  2026-11-09  https://hydra.nixos.org/build/352896086
```
```
$ hydra-check --arch=x86_64-linux python313Packages.ddgs
Build Status for nixpkgs.python313Packages.ddgs.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.ddgs.x86_64-linux
✔                      python3.13-ddgs-9.16.1  2026-11-11  https://hydra.nixos.org/build/353093167
✔                      python3.13-ddgs-9.16.0  2026-11-09  https://hydra.nixos.org/build/352896090
```
