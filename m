From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivalent: init at 149.0.7827.114-445306
Date: Sun, 14 Jun 2026 17:42:56 +0000
Message-ID: <531708.r4493316356@nixpkgs.nixlore.dev>
In-Reply-To: <531708@nixpkgs.nixlore.dev>
References: <531708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531708#pullrequestreview-4493316356
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nixpkgs policy around browsers is pretty strict as they are very security sensitive. 

1. Does upstream keep up with its upstream?

Does the trivalent upstream keep up with chromium? If chromium has a breaking/major change, can the trivalent browser developers have a patch ready quickly?

2. Can Nixpkgs maintainer have patches merged in a timely manner?

This means that there must be AT LEAST one committer as maintainer. The bot is not reliable for security patches. But even that is not enough, as time has shown several times. 


Merging new browsers to Nixpkgs has a very high standard, and even well known forks (LibreWolf) have struggled to meet the demands. 

As this stands, this PR cannot be merged.  I will not close this PR yet, but the burden of proof is on upstream and an active maintainer signing up as a package maintainer.
