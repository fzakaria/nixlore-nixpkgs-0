From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivalent: init at 149.0.7827.114-445306
Date: Sun, 14 Jun 2026 18:34:11 +0000
Message-ID: <531708.c4702667805@nixpkgs.nixlore.dev>
In-Reply-To: <531708@nixpkgs.nixlore.dev>
References: <531708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531708#issuecomment-4702667805
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I will restate the discussion from the Nixpkgs Matrix channel.

> Nixpkgs policy around browsers is pretty strict as they are very security sensitive.
> 
>     1. Does upstream keep up with its upstream?
> 
> 
> Does the trivalent upstream keep up with chromium? If chromium has a breaking/major change, can the trivalent browser developers have a patch ready quickly?

Yes. One of the primary Trivalent maintainers (RoyalOughtness) stated that Trivalent release tags have always followed the corresponding Chromium Stable release within 12 hours. This is verifiable from Trivalent's GitHub releases page. Example:
- 147.0.7727.137: Chromium 2026-04-28, Trivalent 2026-04-28, same day
- 148.0.7778.96: Chromium 2026-05-05, Trivalent 2026-05-06, same day
- 148.0.7778.167: Chromium 2026-05-12, Trivalent 2026-05-12, same day
- 148.0.7778.178: Chromium 2026-05-19, Trivalent 2026-05-23, same day
- 149.0.7827.53: Chromium 2026-06-02, Trivalent 2026-06-02, same day
- 149.0.7827.102: Chromium 2026-06-08, Trivalent 2026-06-08, same day
- 149.0.7827.114: Chromium 2026-06-11, Trivalent 2026-06-11, same day
so on...


>     2. Can Nixpkgs maintainer have patches merged in a timely manner?
> 
> 
> This means that there must be AT LEAST one committer as maintainer. The bot is not reliable for security patches. But even that is not enough, as time has shown several times.

I agree that this is the main blocker. Until a committer wants to take up maintaining this package, I am fine with the PR remaining open.
