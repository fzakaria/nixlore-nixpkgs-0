From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 16:25:23 +0000
Message-ID: <431973.c3237587785@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3237587785
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Review run looks much better now. torchWithRocm fails for 3.12 importing setuptools but is fine for 3.13.
>
> ```
>        > Running phase: buildPhase
>        > Executing pypaBuildPhase
>        > Traceback (most recent call last):
>        >   File "/build/pytorch/setup.py", line 263, in <module>
>        >     import setuptools.command.build_ext
>        > ModuleNotFoundError: No module named 'setuptools'
> ```
Does that make any sense?
