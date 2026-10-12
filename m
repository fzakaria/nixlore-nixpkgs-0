From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add optional Metal support
Date: Mon, 12 Oct 2026 01:08:18 +0000
Message-ID: <557732.c6115958801@nixpkgs.nixlore.dev>
In-Reply-To: <557732@nixpkgs.nixlore.dev>
References: <557732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557732#issuecomment-6115958801
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `mlx-bin`/`mlx-metal` (#524484) and a source build serving different users: the wheels give most people working Metal with no manual download, but a source build allows things the wheel can't: to patch, to customize, to rebuild as part of one's own environment. I don't think they're mutually exclusive.

The unfree part stays build-time only: [`remove-references-to`](https://nixos.org/manual/nixpkgs/stable/#fun-remove-references-to) can strip the toolchain from the output, leaving a runtime closure with no unfree content.


---

> You should probably ping maintainers of the package so that they are aware of the PR.

The package maintainers are usually automatically assigned as reviewers, weird that it did not assign you
