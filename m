From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.sqlite
Date: Mon, 19 Oct 2026 01:10:56 +0000
Message-ID: <565107.c6257526070@nixpkgs.nixlore.dev>
In-Reply-To: <565107@nixpkgs.nixlore.dev>
References: <565107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565107#issuecomment-6257526070
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is worked around by building on a tmpfs instead of whatever the default /nix/var/nix/b may be: `nix-build -A pkgsi686Linux.sqlite --option build-dir /tmp`.

/nix/var/nix/b on my system lives under a /nix btrfs mount point. would be curious from anyone who reproduces this what fs you're using.
