From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssh2: apply security patches
Date: Tue, 30 Jun 2026 13:49:37 +0000
Message-ID: <533237.c4844184309@nixpkgs.nixlore.dev>
In-Reply-To: <533237@nixpkgs.nixlore.dev>
References: <533237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533237#issuecomment-4844184309
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vote to continue adding the patches until a proper release is cut upstream as it is unclear when it's going to happen. Especially when new CVEs with public PoCs continue to arrive (#537001 #537002).
> 
> For reference Debian also pulled the patches: [salsa.debian.org/debian/libssh2/-/tree/master/debian/patches?ref_type=heads](https://salsa.debian.org/debian/libssh2/-/tree/master/debian/patches?ref_type=heads)

OK, I'll cut another branch with current HEAD of libssh2, then we can see how we go from there.
