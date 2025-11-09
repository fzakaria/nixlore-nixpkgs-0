From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add alexphanna
Date: Sun, 09 Nov 2025 14:50:13 +0000
Message-ID: <459978.c3508424712@nixpkgs.nixlore.dev>
In-Reply-To: <459978@nixpkgs.nixlore.dev>
References: <459978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459978#issuecomment-3508424712
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, and thank you for being interested in becoming a maintainer! That's wonderful news.

I see you have another PR open where you want to add yourself as maintainer: https://github.com/NixOS/nixpkgs/pull/459975

To help expedite both PRs, please add context to your other PR's message linking to this one. Since your other PR will fail CI until this is merged, making the dependency clear will help the reviewers prioritize correctly.

For future reference, the cleanest way to do this is to structure the commits within a single PR, following this order:
- material-symbols: 4.0.0-unstable-2025-04-11 -> 4.0.0-unstable-2025-09-18
- maintainers: add alexphanna
- material-symbols: add maintainer alexphanna

However, using a separate PR is fine too! We just need patience for the merges to happen in the correct order.
