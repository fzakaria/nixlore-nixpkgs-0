From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssh2: apply security patches
Date: Tue, 30 Jun 2026 13:36:31 +0000
Message-ID: <533237.c4844060191@nixpkgs.nixlore.dev>
In-Reply-To: <533237@nixpkgs.nixlore.dev>
References: <533237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533237#issuecomment-4844060191
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote to continue adding the patches until a proper release is cut upstream as it is unclear when it's going to happen. Especially when new CVEs with public PoCs continue to arrive (https://github.com/NixOS/nixpkgs/issues/537001 https://github.com/NixOS/nixpkgs/issues/537002).

For reference Debian also pulled the patches: https://salsa.debian.org/debian/libssh2/-/tree/master/debian/patches?ref_type=heads
