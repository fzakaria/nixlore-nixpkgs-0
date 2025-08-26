From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verdict: 1.4.2 -> 1.4.4
Date: Tue, 26 Aug 2025 15:12:17 +0000
Message-ID: <436536.c3224600065@nixpkgs.nixlore.dev>
In-Reply-To: <436536@nixpkgs.nixlore.dev>
References: <436536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436536#issuecomment-3224600065
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 436536 --skip-package paraview --skip-package vtk-full --skip-package-regex python3.*mpi4py --skip-package-regex expliot.*` Commit: `5a726767a322058271cefb6fcdb78875395a34fe`

Lots of Python breakage right now probably due to a python-updates/staging-next merge; in particular, mpi4py times out, which affects expliot and vtk-full, but all unrelated to this PR.
