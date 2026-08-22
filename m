From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libpqxx: Only override stdenv for GCC, not for clang
Date: Sat, 22 Aug 2026 09:47:40 +0000
Message-ID: <555183.c5379619342@nixpkgs.nixlore.dev>
In-Reply-To: <555183@nixpkgs.nixlore.dev>
References: <555183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555183#issuecomment-5379619342
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how much this backport adds, we will not backport the big hydra changes (which are not even in nixpkgs master yet) anyway.

So best case we'll have the new hydra in 26.11 anyway.

Not that this backport hurts in any way, but I also don't know if there's an advantage.
