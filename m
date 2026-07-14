From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Tue, 14 Jul 2026 08:27:03 +0000
Message-ID: <537799.c4966924667@nixpkgs.nixlore.dev>
In-Reply-To: <537799@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#issuecomment-4966924667
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to land this if there are no objections, but I'm conscious that the implementation has changed since it was reviewed and performance could be better [optimised](https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3538493042) (although performance only affects CI).
