From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.viser: 1.0.20 -> 1.0.27 + clean
Date: Sun, 10 May 2026 11:55:34 +0000
Message-ID: <514883.c4415221799@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883#issuecomment-4415221799
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried 3.14 :
```
python3.14-viser> Creating a wheel...
python3.14-viser> pypa build flags: --no-isolation --outdir dist/ --wheel
python3.14-viser> * Getting build dependencies for wheel...
python3.14-viser> 
python3.14-viser> Traceback (most recent call last):
python3.14-viser>   File "/nix/store/dbbv8imj0rh1mnclsckshjcr57bid5qq-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
python3.14-viser>     raise BackendUnavailable(
python3.14-viser>     ...<4 lines>...
python3.14-viser>     )
python3.14-viser> pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'
python3.14-viser> 
python3.14-viser> ERROR Backend 'hatchling.build' is not available.
