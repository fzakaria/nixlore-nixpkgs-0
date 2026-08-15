From: "safwannoobcoder" <safwannoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waterfox: init at 6.6.17
Date: Sat, 15 Aug 2026 15:07:52 +0000
Message-ID: <552815.c5302829321@nixpkgs.nixlore.dev>
In-Reply-To: <552815@nixpkgs.nixlore.dev>
References: <552815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552815#issuecomment-5302829321
X-GitHub-Login: safwannoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for the feedback! I’ve gone ahead and rebased onto the latest master, and I’ve removed the merge commit, so the branch now has a nice, clean linear history. CI is passing all the necessary checks, including build, eval, lint, and commits.

Regarding the infrastructure concern, I completely understand your hesitation about adding another browser build. I’d love to hear your thoughts on whether you think this is worth merging, especially since we already have precedents like librewolf-bin and floorp in nixpkgs that face a similar tradeoff. If you’d prefer I don’t pursue this any further, that’s totally fine too. I really appreciate you taking the time to review!
