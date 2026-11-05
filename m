From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-26.05] lazygit: 0.61.1 -> 0.66.2
Date: Thu, 05 Nov 2026 00:42:34 +0000
Message-ID: <582794.r5778115183@nixpkgs.nixlore.dev>
In-Reply-To: <582794@nixpkgs.nixlore.dev>
References: <582794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582794#pullrequestreview-5778115183
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can either have each individual update commit backported through cherry picks, or a new commit backporting the update in one go, not cherry-picked, and with a reasoning header. The former is preferred, so if you can, please cherry-pick the entire history instead of rewriting commits.
