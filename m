From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.9.0 -> 2.10.0, unbreak cuda build
Date: Fri, 02 Oct 2026 09:19:06 +0000
Message-ID: <568229.c5949028939@nixpkgs.nixlore.dev>
In-Reply-To: <568229@nixpkgs.nixlore.dev>
References: <568229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568229#issuecomment-5949028939
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568229`
Commit: `77080faf586edb7073ebe784f0fb19811e0118ca`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- opensplatWithCuda
- opensplatWithRocm
- python313Packages.torchWithRocm
- python314Packages.torchWithCuda
- python314Packages.torchWithRocm

  :white_check_mark: 4 packages built:

- magma (magma-hip)
- magma-cuda
- magma-cuda-static
- python313Packages.torchWithCuda

I think the torch build failures are unrelated to this PR.
