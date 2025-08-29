From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers.tomkoid: add github
Date: Fri, 29 Aug 2025 10:55:21 +0000
Message-ID: <437480.rc2309858995@nixpkgs.nixlore.dev>
In-Reply-To: <437480@nixpkgs.nixlore.dev>
References: <437480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437480#discussion_r2309858995
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdhtml/package.nix b/pkgs/by-name/md/mdhtml/package.nix

Maybe not the best place for this, but if they don't answer or decide to drop their maintainership, I feel like this package should be dropped as well if it doesn't have any dependencies. They are the upstream developer and it seems odd for us to continue maintaining something added and then abandoned by upstream. The last upstream commit also seems to be over a year old.
