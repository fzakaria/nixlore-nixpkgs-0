From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.7.1 -> 2.8.4
Date: Sat, 29 Nov 2025 08:27:37 +0000
Message-ID: <466008.c3591468261@nixpkgs.nixlore.dev>
In-Reply-To: <466008@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008#issuecomment-3591468261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the ```command `time flock -n -s /data/lock true` unexpectedly succeeded``` test failure to e03a74e5ccddd1758bfaf72fcd40ab1db99ff80a. This was even discovered at the time: https://github.com/NixOS/nixpkgs/pull/285845#issuecomment-1966574412
