From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: Add support for running an unprivileged daemon
Date: Mon, 23 Feb 2026 16:17:18 +0000
Message-ID: <491809.r3842067016@nixpkgs.nixlore.dev>
In-Reply-To: <491809@nixpkgs.nixlore.dev>
References: <491809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491809#pullrequestreview-3842067016
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This should be experimental at least as long as the underlying nix features as stable, but by that token, the barrier to merge should not be too high.

We're backporting this because want to use it in the preexisting test for this in the Nix repo --- that test is currently handrolling it downstream. Having it dogfooded upstream will make it more robust.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
