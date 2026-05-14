From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Thu, 14 May 2026 14:31:15 +0000
Message-ID: <519733.c4451618664@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#issuecomment-4451618664
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we build them to the right place using luarocksConfig and then link them BACK to the old place with a TODO comment for removal?

TBH though I fully agree with teto that setting them via luarocksConfig and doing nothing else is completely fine
