From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helium: init at 0.13.6.1
Date: Mon, 29 Jun 2026 20:46:10 +0000
Message-ID: <536771.r4595256586@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771#pullrequestreview-4595256586
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nixpkgs policy around browsers is pretty strict as they are very security sensitive. 

1. Does upstream keep up with its upstream?

Does the Helium upstream keep up with chromium? If chromium has a breaking/major change, can the Helium browser developers have a patch ready quickly (within a day?)?

2. Can Nixpkgs maintainer have patches merged in a timely manner?

This means that there must be AT LEAST one committer as maintainer. The bot is not reliable for security patches. But even that is not enough, as time has shown several times. As it stands this PR cannot be merged as you are not a committer.  


Merging new browsers to Nixpkgs has a very high standard, and even well known forks (LibreWolf) have struggled to meet the demands. 

As this stands, this PR cannot be merged.  I will not close this PR yet, but the burden of proof is on upstream and an active maintainer signing up as a package maintainer. 

But also note that building from source is extremely preferable to an appimage package, so the fact that is is possible to build from source, and there is a PR that does it, makes this PR not very likely to be used compared to it. I know it is frustrating for PRs to take a while, but as I said, browser packages have a high hurdle, and merging every fork of FireFox and Chromium is unsustainable.
