From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treefmt: and fmt SIGSEGV for package update textadept
Date: Wed, 26 Aug 2026 09:25:01 +0000
Message-ID: <555755.c5423273564@nixpkgs.nixlore.dev>
In-Reply-To: <555755@nixpkgs.nixlore.dev>
References: <555755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555755#issuecomment-5423273564
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by adding a space on the last empty line of the file then I could successfully run `nix fmt` which amended the package.nix. Then pushed the changed and the tests pasted.
