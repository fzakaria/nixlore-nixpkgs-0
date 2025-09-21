From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.opencv: fix eval with allowBroken
Date: Sun, 21 Sep 2025 08:32:24 +0000
Message-ID: <439777.c3315747880@nixpkgs.nixlore.dev>
In-Reply-To: <439777@nixpkgs.nixlore.dev>
References: <439777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439777#issuecomment-3315747880
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try. We can't quite backport everything since it would break everything depending on libdevil, for example. Maybe easiest to apply the desired changes as a patch?!

https://github.com/nixos/cabal2nix/compare/fbe593fe71b916861b97117dfb91f7aae9c4fcce...master
