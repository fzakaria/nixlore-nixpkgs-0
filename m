From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.videoclip: 0-unstable-2025-11-20 -> 0-unstable-2026-01-19
Date: Fri, 23 Jan 2026 09:17:48 +0000
Message-ID: <482946.c3789223438@nixpkgs.nixlore.dev>
In-Reply-To: <482946@nixpkgs.nixlore.dev>
References: <482946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482946#issuecomment-3789223438
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ BatteredBunny is a maintainer of all touched packages.

it seems to want you be a maintainer of the `mpv` package itself? silly requirement, would be nice to get rid of that.

probably it's because we're mixing new-style `pkgs/by-name` idioms with old `callPackage` idioms. for the scripts we just do `mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { }`. maybe there's a more "proper" way we're supposed to expose the scripts; might check how other package sets within the by-name directory do it.
