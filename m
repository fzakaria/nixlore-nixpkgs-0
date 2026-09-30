From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: 1.164.0 -> 1.172.0
Date: Wed, 30 Sep 2026 14:07:04 +0000
Message-ID: <548258.c5912937007@nixpkgs.nixlore.dev>
In-Reply-To: <548258@nixpkgs.nixlore.dev>
References: <548258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548258#issuecomment-5912937007
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I just updated and I'm getting:

```console
...
Successfully built semgrep-1.172.0-cp310.cp311.cp312.cp313.cp314.py310.py311.py312.py313.py314-none-manylinux_2_34_x86_64.whl
Finished creating a wheel...
/build/source/cli/dist /build/source/cli
Unpacking to: unpacked/semgrep-1.172.0...OK
Repacking wheel as ./semgrep-1.172.0-cp310.cp311.cp312.cp313.cp314.py310.py311.py312.py313.py314-none-manylinux_2_34_x86_64.whl...OK
/build/source/cli
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for semgrep-1.172.0-cp310.cp311.cp312.cp313.cp314.py310.py311.py312.py313.py314-none-manylinux_2_34_x86_64.whl
  - pyjwt~=2.13.0 not satisfied by version 2.14.0
  ```
  
  I also see that right now on master: https://github.com/NixOS/nixpkgs/blob/33febfda9a6c43cf9e752594cecc646368cafe15/pkgs/development/python-modules/pyjwt/default.nix#L15-L16
  
  The version is 2.14.0, so the error makes sense, am I getting something mistaken? Thanks!
