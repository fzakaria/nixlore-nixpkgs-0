From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray.optional-dependencies.complete: fix the eval
Date: Mon, 29 Dec 2025 20:56:27 +0000
Message-ID: <475144.c3697528063@nixpkgs.nixlore.dev>
In-Reply-To: <475144@nixpkgs.nixlore.dev>
References: <475144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475144#issuecomment-3697528063
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like a trivial fix, are theses not evaluated by nixpkgs CI?

AFAIU there are no CI tests outside basic hydra attributes.

> Also wondering the choice of `pypy310` in your commit title (building `pkgs.pypy310Packages.xarray` causes `xarray-2025.12.0 not supported for interpreter pypy3.10`)

My eval script goes through all attributes in order. `pypy` is slightly earlier than `python` ones.
