From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Thu, 15 Oct 2026 14:43:30 +0000
Message-ID: <574139.c6194814866@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6194814866
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the fact the epic games launcher uses GE-Proton i needed to use steam.buildRuntimeEnv.

Thanks, you're right, I had missed this. I've switched to `steam.buildRuntimeEnv`, following what heroic does and using your flake as a reference too. Windows games now launch fine through Proton (tested on two DX12 games).

> Couldn't this use makeBinaryWrapper instead of makeWrapper?

Yes, I did miss that, but it seems that now it isn't required (see above). I've amended the commit as per policy (and updated it to 0.96.0), and updated the PR body for consistency.

>  Also please at least attempt to not use AI for your PR messages.

Regarding this: the content is mine. I wrote the points myself and edited the text afterwards. I just used AI to polish the English since I'm not a native speaker, which is probably why some phrasing sounds AI-made, but I get that some patterns can be triggering, sorry. Also, that specific line is unchanged from my original "pre-polish" draft. 
Also, I was going to say there was no need to attach a screenshot, I wouldn't have edited it to make you look crazy, but I've actually removed that entry now, since I've rebased and added a commit adding myself as a maintainer :) Just so you know.
