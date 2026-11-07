From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimstack: init at 1.1.0
Date: Sat, 07 Nov 2026 10:28:01 +0000
Message-ID: <581142.c6705621220@nixpkgs.nixlore.dev>
In-Reply-To: <581142@nixpkgs.nixlore.dev>
References: <581142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581142#issuecomment-6705621220
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya. Thanks for packaging. I have my own fork of RimStack with some modifications, with a slightly different [package.nix](https://github.com/Adda0/RimStack/blob/ideas-tip/nix/package.nix). My fork makes changes where the stored data are not backwards compatible, however, so I cannot verify that this PR works as is, but it looks good to me.

The package, however, fails to build on aarch64-darwin due to missing Qt headers, it seems.

Feel free to add [me](https://github.com/NixOS/nixpkgs/blob/f5d08fbb3daf0e32ef01206b9d3d685df897ea5d/maintainers/maintainer-list.nix#L718) as a maintainer. I would be happy to help maintain the package.
