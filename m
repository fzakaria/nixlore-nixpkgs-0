From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db{53,60,63,}: fix build against gcc 15
Date: Mon, 15 Sep 2025 22:15:26 +0000
Message-ID: <442648.c3294146217@nixpkgs.nixlore.dev>
In-Reply-To: <442648@nixpkgs.nixlore.dev>
References: <442648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442648#issuecomment-3294146217
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am doing something wrong, but `db53` does not build with this on either `staging` or `master` for me.
Log (basically fails in a lot of places with `incompatible-pointer-types`):
https://gist.github.com/ghpzin/538a0831e2131b15752876821f33989e
`db6` and `db62` build fine.
~Seems like ofborg managed to build it too, so maybe something changed in these 2 days.~
Never mind last part, `gcc15` PR is not merged so ofborg just built it with `gcc14`.
