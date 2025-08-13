From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 20:27:38 +0000
Message-ID: <433437.c3185635952@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3185635952
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, I remember now.

I'm still unsure if expecting users to already be in the nixpkgs shell before running update scripts is reasonable, but it is better than using the wrong formatter.

I wonder if these update scripts added back `nixfmt` and/or `nixfmt-rfc-style` to the shebang, because their respective package maintainers weren't aware they were supposed to run their update scripts from within the nixpkgs shell?
