From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 22:20:17 +0000
Message-ID: <514526.r4192094323@nixpkgs.nixlore.dev>
In-Reply-To: <514526@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#pullrequestreview-4192094323
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm hesitant to believe that the runtime install method will be merged as it goes against the general nixpkgs ethos, especially as it immediately cedes control of the package to flatpak.
Personally, I'm not _massively_ against this as a stop-gap solution, but we may find that the committers are not as open to this being merged. I'm more in favour of this PR over #479368 as it will actually build correctly every time at least.

Not trying to be negative, just hopefully somewhat realistic. 

Nonetheless I've suggested some changes in the event that this is merged, I hope they help.
