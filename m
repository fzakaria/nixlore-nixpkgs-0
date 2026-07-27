From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python3-otr: fix build, modernize
Date: Mon, 27 Jul 2026 06:00:38 +0000
Message-ID: <546133.c5087802472@nixpkgs.nixlore.dev>
In-Reply-To: <546133@nixpkgs.nixlore.dev>
References: <546133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546133#issuecomment-5087802472
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sipsimple has an issue when I tried to use `pyprojectVersionPatchHook`
```
       > Executing pyprojectVersionPatchPhase
       > Traceback (most recent call last):
       >   File "/nix/store/2vag7l00xmrqbxj67k8c2wix9isgp9j7-pyproject-version-patch-hook.py", line 11, in <module>
       >     with open('pyproject.toml', 'r') as f:
       >          ~~~~^^^^^^^^^^^^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: 'pyproject.toml'
       For full logs, run:
         nix log /nix/store/9rfz653ds7vgc0i16zrcw2mmch1m7r3j-python3.14-python3-sipsimple-5.3.3.2.drv

```
I am going to look into this.
