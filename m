From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crush: 0.6.1 -> 0.7.4
Date: Sat, 23 Aug 2025 12:26:33 +0000
Message-ID: <435690.c3216852668@nixpkgs.nixlore.dev>
In-Reply-To: <435690@nixpkgs.nixlore.dev>
References: <435690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435690#issuecomment-3216852668
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of surpised on why we're getting a merge conflict here. Seems we caught a random stray from a revert.

Looking through https://github.com/NixOS/nixpkgs/commit/106b1418bc30cbae35addcb643a883e22de9573b I really don't understand why `crush` should have been affected. I don't think it ever went through staging, nor does it use python. Also, the associated PR seems for something else entirely. The revert looks like many other unrelated packages could have been affected.

Few questions for @mweinelt:
Are you sure that the revert was scoped correctly?
Are there further irregularities incoming, or can/should we rebase and move on?
Is there any associated discussion/review/explaination, that could have been linked to the revert?
Is somebody making sure that we didn't downgrade many other unrelated packages?
