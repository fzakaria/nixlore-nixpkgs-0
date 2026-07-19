From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: fix hash
Date: Sun, 19 Jul 2026 08:56:44 +0000
Message-ID: <543386.c5015113260@nixpkgs.nixlore.dev>
In-Reply-To: <543386@nixpkgs.nixlore.dev>
References: <543386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543386#issuecomment-5015113260
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried:
- building from the commit (07f91c8e14bb12912e0025791aae75f2a42d6aea) that introduced this hash in case `fetchFromGitHub` changed in the meantime
- building using `lix` instead of `nix` because I think that's what I used at the time

And my build from this now failing hash (`/nix/store/y9g3xsxwx7h4305wv9g7xwrdifpccr7r-perfect_dark-0-unstable-2026-05-29/bin/io.github.perfect_dark_pc_port.perfect_dark`) works perfectly well!
