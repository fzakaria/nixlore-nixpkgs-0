From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.onetbb
Date: Thu, 18 Dec 2025 04:47:33 +0000
Message-ID: <468506.c3668355897@nixpkgs.nixlore.dev>
In-Reply-To: <468506@nixpkgs.nixlore.dev>
References: <468506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468506#issuecomment-3668355897
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd also be nice to not have it as a Nix dependency if it's not that necessary for its operation.

it's not necessary; dragged in via `libblake3` for more performant hashing, i believe. configuring `libblake3.override { useTBB = false; }` should produce a working `pkgsStatic.nix` on master today.
