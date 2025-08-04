From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: explicitly include libopenmp on Darwin x86_64
Date: Mon, 04 Aug 2025 03:09:44 +0000
Message-ID: <430808.c3148996583@nixpkgs.nixlore.dev>
In-Reply-To: <430808@nixpkgs.nixlore.dev>
References: <430808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430808#issuecomment-3148996583
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally an empty `nixpkgs-review` would worry me, but I confirmed building on both aarch64 and x86-64. This PR maintains the status quo for aarch64 builds and uses the non-broken x86_64 builds from the prior PR. So I guess it makes sense.
