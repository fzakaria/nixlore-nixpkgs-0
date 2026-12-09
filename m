From: "ignic" <ignic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] linuxPackages.it87: install module through modules_install
Date: Wed, 09 Dec 2026 17:55:01 +0000
Message-ID: <576605.c7560687986@nixpkgs.nixlore.dev>
In-Reply-To: <576605@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605#issuecomment-7560687986
X-GitHub-Login: ignic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209175501.cf0QJbLmFtIkSuDmZo1ASN4Khs39R85992KaX0dTbJE@z>

Hi @JohnRTitor, I’m quoting you regarding PR [587980](https://github.com/NixOS/nixpkgs/pull/587980), which was recently merged.

I don’t mean to stir up any controversy, but since this was my first contribution, I’d like to understand what went wrong—why this PR was overlooked, even though it was created several weeks before [587980](https://github.com/NixOS/nixpkgs/pull/587980).

Furthermore, I believe this PR is "better" than the one that was merged; it places the module in the `updates` directory, which takes higher priority during module loading. This prevents the in-tree kernel version of the module from being loaded instead of this fixed version—a point correctly identified by @luvvlyjude.

Thank you!!!
