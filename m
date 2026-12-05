From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsl: 2.8 -> 2.9, cleanup
Date: Sat, 05 Dec 2026 20:04:37 +0000
Message-ID: <596730.c7444508615@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730#issuecomment-7444508615
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address the build failures mentioned above:
- `python3Packages.casatools` is failing on `unstable` ([recent builds](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.casatools.x86_64-linux))
  - `python3Packages.casatasks` is a dependent
- ~~`xyce-parallel` doesn't depend on `gsl` at all~~
- ~~still working on `xyce-parallel`.  Maybe @fedeinthemix can shed some light here?~~ Upon further inspection, `xyce-parallel` is currently failing on [`staging-next`](https://hydra.nixos.org/job/nixos/staging-next/nixpkgs.xyce-parallel.x86_64-linux)

The rest will be fixed in the PRs mentioned in the description.
