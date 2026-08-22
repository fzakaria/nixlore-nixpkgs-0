From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 41 EOL
Date: Sat, 22 Aug 2026 18:25:55 +0000
Message-ID: <555100.c5381925929@nixpkgs.nixlore.dev>
In-Reply-To: <555100@nixpkgs.nixlore.dev>
References: <555100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555100#issuecomment-5381925929
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > sharedown wraps the electron binary directly, meaning it doesn't depend on it's lockfile's internal electron version. I have explicitly set `electron = electron_43` and it runs successfully, however the pkg already uses the bare `electron` pkg which is aliased to 43 [here](https://github.com/NixOS/nixpkgs/blob/599f6fbc3e47064c6f69f09e05f0a9f96297f6a3/pkgs/top-level/all-packages.nix#L4797), so no need to update.
> 
> https://github.com/NixOS/nixpkgs/blob/c387c74648bc14fb5ebdb72a1703a9ad64e03777/pkgs/by-name/sh/sharedown/package.nix#L18-L24
> 
> Because of this let `electron = electron_41` in block, it bypasses the default electron alias you mentioned.

Oops, didn't fetch from upstream yet, seems as this was added 2 days ago. Sorry!
