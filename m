From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-snapshotter: 0.2.1 -> 0.3.0
Date: Wed, 17 Sep 2025 10:26:12 +0000
Message-ID: <435744.c3302345991@nixpkgs.nixlore.dev>
In-Reply-To: <435744@nixpkgs.nixlore.dev>
References: <435744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435744#issuecomment-3302345991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehrm.... I think somebody managed to introduce IFD to Nixpkgs here?

https://github.com/NixOS/nixpkgs/blob/242de16867310c339d3ab4292f0166d07dfaf997/pkgs/by-name/ni/nix-snapshotter/package.nix#L11-L18

This is IFD - Eval just doesn't catch it, because it is hidden in an attribute of a derivation, where Eval doesn't recurse to.
