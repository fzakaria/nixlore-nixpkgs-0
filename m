From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 22:16:07 +0000
Message-ID: <487363.c3874157767@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3874157767
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (In fact, by the same logic, there's probably a reasonable argument to just _remove_ the external abc-verifier package because it is pretty much only ever used for other programs internally in this way; me adding it originally was likely a mistake. The only reason I can think you'd want it is to test upstream abc against one a tool uses, but this is not particularly common, IME.)

I beg to differ. Openroad having two versions of abc in one repo is ... not good, to put it very mildly.

Yosys merges Berkeley every week from what I see, and releases every month. If Openroad could pull itself together and merge with them, you had a version every month to test against. Heck, they could release weekly or even daily as magic and netgen do.

And to mention it again: You can always pin!
