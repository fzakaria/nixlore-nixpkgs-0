From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: 6.5 -> 9.2
Date: Sun, 07 Dec 2025 12:18:03 +0000
Message-ID: <463732.c3621966681@nixpkgs.nixlore.dev>
In-Reply-To: <463732@nixpkgs.nixlore.dev>
References: <463732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463732#issuecomment-3621966681
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a module and test here:
https://github.com/markuskowa/nix-system/blob/master/modules/nfs-ganesha.nix
https://github.com/markuskowa/nix-system/blob/master/tests/nfs-ganesha.nix

The test can be run with:
`nix-build release.nix --arg nixpkgs <path to nixpkgs> -A tests.nfs-ganesha`

I never upstreamed the module (still needs some clean up).
