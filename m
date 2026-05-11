From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 10:22:18 +0000
Message-ID: <518968.c4419700196@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968#issuecomment-4419700196
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we combine the fix of the native library loading and adding `sox` to the runtime?

I'm happy with whatever the maintainers' prefer. 

I think https://github.com/NixOS/nixpkgs/pull/518983 is a better 'rooted' solution that takes into consideration what the core of the problem is while also "just making it work" like the approach taken here.
