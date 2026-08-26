From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textadept: update qt5 -> qt6
Date: Wed, 26 Aug 2026 09:23:53 +0000
Message-ID: <555186.c5423260920@nixpkgs.nixlore.dev>
In-Reply-To: <555186@nixpkgs.nixlore.dev>
References: <555186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555186#issuecomment-5423260920
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by adding a space on the last empty line of the file then I could successfully run `nix fmt` which amended the package.nix. Then pushed the changed and the tests pasted.
