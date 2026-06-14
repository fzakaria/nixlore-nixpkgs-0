From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysdl3: update docfile hashes again
Date: Sun, 14 Jun 2026 04:26:24 +0000
Message-ID: <530019.c4700685021@nixpkgs.nixlore.dev>
In-Reply-To: <530019@nixpkgs.nixlore.dev>
References: <530019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530019#issuecomment-4700685021
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry I didn't get any notification for this, but I tested it quickly with this, and it seems like it's fixed:
```
nix-shell -p python313 python313Packages.pysdl3 -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/9e3898872c7cca39920ab56c89a715e333cbaa34
python -m timeit -n 1 -r 1 'import sdl3'
```
output:
```
1 loop, best of 1: 1.1 sec per loop
```
