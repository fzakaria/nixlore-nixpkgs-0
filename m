From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Mon, 11 May 2026 15:05:19 +0000
Message-ID: <518519.c4421937496@nixpkgs.nixlore.dev>
In-Reply-To: <518519@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#issuecomment-4421937496
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once I'm caught up on build regressions, I plan to do fortify-headers 3.0.2, and musl 1.2.6.  I'm not sure about order yet.  Probably fortify-headers will be easier, so I think it'll be first.  In each case I will be testing and fixing a subset of packages before I open the PR to do the updates to avoid updating with known regressions, so when depends on how many of those regressions there are and how easy they are to fix.
