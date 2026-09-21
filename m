From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Mon, 21 Sep 2026 12:05:40 +0000
Message-ID: <537781.c5760198823@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5760198823
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you think this is ready to be included in the upcoming `staging-next` iteration? We're tentatively planning to upgrade glibc by a year of development in the same iteration as well 😅

i think so! the main work that remains is the whack-a-mole that will need to continue to fix the regressions in leaf packages/ones with a few reverse dependencies. if we want to have that happen, we're probably better off doing this on master, since we'll have more eyes on it helping out. this is especially true with the release of 26.11 coming in just two months, i think. i figure we should probably only delay if we want to push this until *after* branch off, but personally i think this is fine to get in.
