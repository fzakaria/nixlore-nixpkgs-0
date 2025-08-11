From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh
Date: Mon, 11 Aug 2025 15:15:06 +0000
Message-ID: <432112.c3175317628@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112#issuecomment-3175317628
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you should be targeting the master branch, not the nixos release branch unless your doing a backport, which your not since you updating to an even later version on nixos-unstable and also adding yourself as a maintainer. So you should rebase to master and then add the backport: release 25.05 label.
